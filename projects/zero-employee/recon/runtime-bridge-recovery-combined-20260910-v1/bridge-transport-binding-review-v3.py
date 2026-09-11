"""Isolated data-flow and delivery-state review. No live provider calls.
PROVES: frozen target actually drives tick, and unfinished attempts are not consumed.
PAID-FAILURE: freezing B beside a previously-read transport target A is still misbinding.
proven-at: UNPROVEN until isolated receipt.
"""
import json,tempfile,traceback
from pathlib import Path
from zero_employee import relay
from zero_employee.runtimes.codex import tick
from zero_employee.scaffold import init_corpus

def fixture():
    root=Path(tempfile.mkdtemp(prefix="transport-binding-review-"))/"org"
    init_corpus(root)
    relay.register(root,seat="master",instance_id="sender",runtime="codex",thread_id="sender-a")
    relay.register(root,seat="sparring",instance_id="receiver",runtime="codex",thread_id="receiver-a")
    msg=relay.send(root,from_instance="sender",to_instance="receiver",kind="canary",body="provenance",message_id="msg_provenance")
    return root,msg.message_id,relay.load_instance(root,"receiver").runtime_address

def actual_tick_rebind(boundary):
    root,mid,original=fixture()
    real_begin=relay.begin_delivery_attempt
    def rebind():
        relay.register(root,seat="sparring",instance_id="receiver",runtime="codex",thread_id="receiver-b")
    class MeasuredTransport:
        def __init__(self):self.effects=[]
        def deliver(self,thread,payload):
            self.effects.append(thread)
            if boundary=="effect":rebind()
    transport=MeasuredTransport()
    def rebind_before_freeze(*args,**kwargs):
        rebind();return real_begin(*args,**kwargs)
    if boundary=="before_freeze":
        # tick imports begin_delivery_attempt at module scope.
        import zero_employee.runtimes.codex as codex_module
        prior=codex_module.begin_delivery_attempt
        codex_module.begin_delivery_attempt=rebind_before_freeze
    try:outcome=tick(root,transport)
    finally:
        if boundary=="before_freeze":codex_module.begin_delivery_attempt=prior
    assert len(transport.effects)==1,transport.effects
    after=relay.load_message(root,mid)
    assert after.delivery_incarnation in [None,transport.effects[0]],(
        "recorded delivery target differs from actual transport target",
        transport.effects,after.model_dump(mode="json"))
    if transport.effects[0]!=relay.load_instance(root,"receiver").runtime_address:
        try:relay.ack_bound(root,mid,by_instance="receiver",expected_delivery_attempt=after.delivery_attempts)
        except relay.RelayError:pass
        else:raise AssertionError("replacement consumed predecessor delivery")
    return {"tick":outcome,"actual_target":transport.effects[0],"recorded":after.delivery_incarnation}

def overlapping_begins():
    root,mid,original=fixture()
    first=relay.begin_delivery_attempt(root,mid)
    try:second=relay.begin_delivery_attempt(root,mid)
    except relay.RelayError:return {"second_begin":"refused"}
    assert second.delivery_attempts==first.delivery_attempts,(
        "unresolved first attempt silently superseded",first.delivery_attempts,second.delivery_attempts)
    return {"second_begin":"same_attempt"}

def ack_before_new_effect():
    root,mid,original=fixture()
    attempt=relay.begin_delivery_attempt(root,mid);relay.mark_delivered(root,mid,expected_attempt=attempt.delivery_attempts)
    relay.ack_bound(root,mid,by_instance="receiver",expected_delivery_attempt=1)
    current=relay.begin_delivery_attempt(root,mid)
    try:relay.ack_bound(root,mid,by_instance="receiver",expected_delivery_attempt=current.delivery_attempts)
    except relay.RelayError:return {"unobserved_attempt_ack":"refused"}
    raise AssertionError("new attempt consumed before any transport completion")

cases=[("tick_rebind_during_effect",lambda:actual_tick_rebind("effect")),
       ("tick_rebind_before_freeze",lambda:actual_tick_rebind("before_freeze")),
       ("overlapping_begins",overlapping_begins),
       ("ack_before_new_effect",ack_before_new_effect)]
results=[]
for name,fn in cases:
    try:results.append({"case":name,"outcome":"PASS","evidence":fn()})
    except Exception as exc:
        traceback.print_exc();results.append({"case":name,"outcome":"FAIL","error":str(exc)})
    print(json.dumps(results[-1]),flush=True)
print(json.dumps({"transport_and_state_review":results}),flush=True)
raise SystemExit(any(x["outcome"]!="PASS" for x in results))
