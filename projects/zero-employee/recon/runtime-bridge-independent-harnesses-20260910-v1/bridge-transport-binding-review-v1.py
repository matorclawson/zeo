"""Isolated Python data-flow test, not a live provider transport proof.
PROVES: the real tick entrypoint does not relabel a delivery after recipient rebind.
PAID-FAILURE: post-effect registry lookup can attribute A's delivery to B.
proven-at: UNPROVEN until isolated receipt.
"""
import json,tempfile
from pathlib import Path
from zero_employee import relay
from zero_employee.runtimes.codex import tick
from zero_employee.scaffold import init_corpus
root=Path(tempfile.mkdtemp(prefix="transport-binding-review-"))/"org"
init_corpus(root)
relay.register(root,seat="master",instance_id="sender",runtime="codex",thread_id="sender-a")
relay.register(root,seat="sparring",instance_id="receiver",runtime="codex",thread_id="receiver-a")
msg=relay.send(root,from_instance="sender",to_instance="receiver",kind="canary",body="provenance",message_id="msg_provenance")
original=relay.load_instance(root,"receiver").runtime_address
class MeasuredTransport:
    def __init__(self):self.effects=[]
    def deliver(self,thread,payload):
        self.effects.append({"actual_target":thread,"payload":payload})
        relay.register(root,seat="sparring",instance_id="receiver",runtime="codex",thread_id="receiver-b")
transport=MeasuredTransport()
outcome=tick(root,transport)
assert len(transport.effects)==1,transport.effects
assert transport.effects[0]["actual_target"]==original
current=relay.load_instance(root,"receiver").runtime_address
assert current!=original,"fixture failed to rebind"
after=relay.load_message(root,msg.message_id)
assert after.delivery_incarnation!=current,("transport target was relabelled",after.model_dump(mode="json"),transport.effects)
try:
    relay.ack_bound(root,msg.message_id,by_instance="receiver",expected_delivery_attempt=after.delivery_attempts)
except relay.RelayError:pass
else:raise AssertionError("replacement recipient consumed predecessor delivery")
print(json.dumps({"check":"real_tick_preserves_transport_target_across_rebind","outcome":"PASS","tick":outcome,"actual_target":original,"replacement":current,"message":after.model_dump(mode="json")}),flush=True)
