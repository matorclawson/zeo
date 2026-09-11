"""Independent receipt behavior review. Run only in isolated CI.
PROVES: attempt/incarnation binding and legacy acknowledgement separation.
PAID-FAILURE: stale receipt from attempt1 reclassified as consumed after attempt2.
proven-at: UNPROVEN until isolated receipt is recorded.
"""
import json
import tempfile
import traceback
from pathlib import Path
from zero_employee import relay
from zero_employee.scaffold import init_corpus

def fixture():
    root=Path(tempfile.mkdtemp(prefix="receipt-review-"))/"org"
    init_corpus(root)
    relay.register(root,seat="master",instance_id="sender",runtime="claude",thread_id="sender-session")
    relay.register(root,seat="sparring",instance_id="receiver",runtime="claude",thread_id="recipient-session-a")
    relay.register(root,seat="stream",instance_id="other",runtime="claude",thread_id="other-session")
    msg=relay.send(root,from_instance="sender",to_instance="receiver",kind="canary",body="independent receipt review",message_id="msg_review")
    return root,msg.message_id,relay.load_instance(root,"receiver").runtime_address

def delivered(root,mid):
    attempt=relay.begin_delivery_attempt(root,mid)
    return relay.mark_delivered(root,mid,expected_attempt=attempt.delivery_attempts)

def bound(root,mid,inc,attempt=1,recipient="receiver"):
    return relay.ack_bound(root,mid,by_instance=recipient,expected_delivery_attempt=attempt)

def refused(fn):
    try: fn()
    except relay.RelayError: return
    raise AssertionError("Expected typed refusal, operation succeeded")

def not_consumed(root,mid):
    kind=relay.acknowledgement_kind(relay.load_message(root,mid))
    assert kind!="consumed",kind

def positive():
    r,m,i=fixture();delivered(r,m)
    result=bound(r,m,i)
    assert relay.acknowledgement_kind(result)=="consumed"
    assert result.consumption_receipt_delivery_attempt==1
    assert result.consumption_receipt_incarnation==i
    assert result.consumption_receipt_recorded_at is not None

def legacy_only():
    r,m,i=fixture();delivered(r,m);relay.ack(r,m);not_consumed(r,m)

def wrong_recipient():
    r,m,i=fixture();delivered(r,m)
    refused(lambda:bound(r,m,i,recipient="other"));not_consumed(r,m)

def wrong_incarnation():
    r,m,i=fixture();delivered(r,m)
    msg=relay.load_message(r,m);msg.delivery_incarnation="not-the-recipient-incarnation"
    relay.save_message(r,msg)
    refused(lambda:bound(r,m,i));not_consumed(r,m)

def wrong_attempt():
    r,m,i=fixture();delivered(r,m)
    refused(lambda:bound(r,m,i,attempt=2));not_consumed(r,m)

def queued_attempt_zero():
    r,m,i=fixture()
    refused(lambda:bound(r,m,i,attempt=0));not_consumed(r,m)

def retired_recipient():
    r,m,i=fixture();delivered(r,m);relay.retire(r,"receiver")
    refused(lambda:bound(r,m,i));not_consumed(r,m)

def redelivery_then_legacy():
    r,m,i=fixture();delivered(r,m);bound(r,m,i)
    delivered(r,m);relay.ack(r,m);not_consumed(r,m)

def failed_delivery_after_bound_ack():
    r,m,i=fixture();delivered(r,m);bound(r,m,i)
    attempt=relay.begin_delivery_attempt(r,m);relay.mark_delivery_failed(r,m,"independent subsequent attempt failure",expected_attempt=attempt.delivery_attempts);not_consumed(r,m)

def rebound_recipient_cannot_claim_old_delivery():
    r,m,i=fixture();delivered(r,m)
    relay.register(r,seat="sparring",instance_id="receiver",runtime="claude",thread_id="recipient-session-b")
    changed=relay.load_instance(r,"receiver").runtime_address
    assert changed!=i,"rebind fixture did not change the actual public runtime address"
    refused(lambda:bound(r,m,changed));not_consumed(r,m)

CASES=[positive,legacy_only,wrong_recipient,wrong_incarnation,wrong_attempt,queued_attempt_zero,
       retired_recipient,redelivery_then_legacy,failed_delivery_after_bound_ack,
       rebound_recipient_cannot_claim_old_delivery]
results=[]
for case in CASES:
    try:
        case();results.append({"case":case.__name__,"outcome":"PASS"})
    except Exception as exc:
        traceback.print_exc()
        results.append({"case":case.__name__,"outcome":"FAIL","error":str(exc)})
    print(json.dumps(results[-1]),flush=True)
print(json.dumps({"receipt_review_results":results}),flush=True)
raise SystemExit(any(r["outcome"]!="PASS" for r in results))
