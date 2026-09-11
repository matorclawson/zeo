// Independent Principal review. Execute only in isolated CI.
// Real Go adapter -> installed Python CLI -> canonical relay files.
// No host runtime, live target, or provider messaging is used.
package main

import (
	"context"
	"encoding/json"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge"
)

func principalReviewPython(t *testing.T, script string, args ...string) string {
	t.Helper()
	py := os.Getenv("PRINCIPAL_REVIEW_PYTHON")
	if py == "" {
		t.Fatal("isolated review requires pinned Python")
	}
	cmd := exec.Command(py, append([]string{"-c", script}, args...)...)
	for _, v := range os.Environ() {
		if !strings.HasPrefix(v, "ZEO_RELAY_ROOT=") && !strings.HasPrefix(v, "ZEO_INSTANCE_ID=") {
			cmd.Env = append(cmd.Env, v)
		}
	}
	out, err := cmd.CombinedOutput()
	if err != nil {
		t.Fatalf("real Python failed: %v\n%s", err, out)
	}
	return strings.TrimSpace(string(out))
}
func principalReviewFixture(t *testing.T) relayAuthorityDirectory {
	t.Helper()
	root := filepath.Join(t.TempDir(), "org")
	principalReviewPython(t, `
import sys
from pathlib import Path
from zero_employee.scaffold import init_corpus
from zero_employee import relay
root=Path(sys.argv[1]);init_corpus(root)
relay.register(root,seat="master",instance_id="sender",runtime="claude",thread_id="sender-session")
relay.register(root,seat="sparring",instance_id="receiver",runtime="claude",thread_id="recipient-session")
`, root)
	return relayAuthorityDirectory{RelayRoot: root, ZeoBin: os.Getenv("PRINCIPAL_REVIEW_ZEO")}
}
func principalReviewSendBegin(t *testing.T, d relayAuthorityDirectory, id string) uint64 {
	t.Helper()
	ctx := context.Background()
	if err := d.SendMessage(ctx, id, "sender", "receiver", "canary", "Independent isolated Go adapter review"); err != nil {
		t.Fatal(err)
	}
	host, err := os.Hostname()
	if err != nil {
		t.Fatal(err)
	}
	begun, err := d.BeginDelivery(ctx, id, fmt.Sprintf("%s:%d", host, os.Getpid()))
	if err != nil {
		t.Fatal(err)
	}
	if begun.DeliveryAttempts != 1 {
		t.Fatalf("unexpected first attempt: %+v", begun)
	}
	return begun.DeliveryAttempts
}
func TestPrincipalReviewRealRelayRoundTrip(t *testing.T) {
	d := principalReviewFixture(t)
	ctx := context.Background()
	fences := unattendedbridge.DispatchFenceStore{Root: t.TempDir()}
	commandID := domain.MustNewID("lifecycle")
	fence, err := fences.Mint(commandID, "receiver", 1, time.Now())
	if err != nil {
		t.Fatal(err)
	}
	id := fence.Fence
	n := principalReviewSendBegin(t, d, id)
	if _, err := d.AckBound(ctx, id, "receiver", n); err == nil {
		t.Fatal("accepted acknowledgement before transport")
	}
	if err := d.MarkDelivered(ctx, id, n); err != nil {
		t.Fatal(err)
	}
	kind, err := d.AckBound(ctx, id, "receiver", n)
	if err != nil || kind != "consumed" {
		t.Fatalf("ack kind=%s err=%v", kind, err)
	}
	status, err := d.MessageStatus(ctx, id)
	if err != nil || status.AcknowledgementKind != "consumed" {
		t.Fatalf("status=%+v err=%v", status, err)
	}
	driver := unattendedbridge.BoundTerminalDriver{Messages: d, Fences: fences}
	endpoint := lifecycle.ActorEndpoint{EndpointID: "receiver", ProviderSessionID: "recipient-session", BindingID: "binding-review", LeaseEpoch: 1, Generation: 1}
	injection := lifecycle.Injection{CommandID: commandID, ProviderTurnID: id, ProviderSessionID: "recipient-session"}
	result, err := driver.Poll(ctx, endpoint, injection)
	if err != nil || result == nil {
		t.Fatalf("real receipt did not reach Poll: result=%+v err=%v", result, err)
	}
	if result.Receipt.CommandID != commandID || result.Receipt.EndpointID != "receiver" {
		t.Fatalf("wrong receipt: %+v", result)
	}
}
func TestPrincipalReviewRootOverrideCannotRedirect(t *testing.T) {
	intended := principalReviewFixture(t)
	decoy := principalReviewFixture(t)
	t.Setenv("ZEO_RELAY_ROOT", filepath.Join(decoy.RelayRoot, "executions", "relay"))
	if err := intended.SendMessage(context.Background(), "msg_go_root", "sender", "receiver", "canary", "root binding"); err != nil {
		t.Fatal(err)
	}
	result := principalReviewPython(t, `
import sys,json
from pathlib import Path
from zero_employee import relay
print(json.dumps([relay.message_path(Path(p),"msg_go_root").exists() for p in sys.argv[1:]]))
`, intended.RelayRoot, decoy.RelayRoot)
	if result != "[true, false]" {
		t.Fatalf("wrong ledger received message: %s", result)
	}
}
func TestPrincipalReviewWatcherOwnsAttemptAfterHelperExit(t *testing.T) {
	d := principalReviewFixture(t)
	id := "msg_go_owner"
	principalReviewSendBegin(t, d, id)
	result := principalReviewPython(t, `
import sys,json
from pathlib import Path
from zero_employee import relay
root=Path(sys.argv[1]);mid=sys.argv[2]
relay.reclaim_expired_delivery_attempt(root,mid)
m=relay.load_message(root,mid)
print(json.dumps({"owner":m.delivery_attempt_owner,"status":m.delivery_attempt_status}))
`, d.RelayRoot, id)
	var got struct {
		Owner  string
		Status string
	}
	if err := json.Unmarshal([]byte(result), &got); err != nil {
		t.Fatal(err)
	}
	host, err := os.Hostname()
	if err != nil {
		t.Fatal(err)
	}
	if got.Owner != fmt.Sprintf("%s:%d", host, os.Getpid()) || got.Status != "in_flight" {
		t.Fatalf("live watcher lost ownership after helper exit: %s", result)
	}
}
func TestPrincipalReviewExitedWatcherHelper(t *testing.T) {
	if os.Getenv("PRINCIPAL_REVIEW_CHILD") != "1" {
		t.Skip("reexec helper")
	}
	d := relayAuthorityDirectory{RelayRoot: os.Getenv("PRINCIPAL_REVIEW_CORPUS"), ZeoBin: os.Getenv("PRINCIPAL_REVIEW_ZEO")}
	principalReviewSendBegin(t, d, "msg_go_departed")
}
func TestPrincipalReviewExitedWatcherIsReclaimed(t *testing.T) {
	d := principalReviewFixture(t)
	cmd := exec.Command(os.Args[0], "-test.run=^TestPrincipalReviewExitedWatcherHelper$")
	cmd.Env = append(os.Environ(), "PRINCIPAL_REVIEW_CHILD=1", "PRINCIPAL_REVIEW_CORPUS="+d.RelayRoot)
	out, err := cmd.CombinedOutput()
	if err != nil {
		t.Fatalf("child watcher: %v %s", err, out)
	}
	status := principalReviewPython(t, `
import sys
from pathlib import Path
from zero_employee import relay
r=Path(sys.argv[1]);relay.reclaim_expired_delivery_attempt(r,"msg_go_departed")
print(relay.load_message(r,"msg_go_departed").delivery_attempt_status)
`, d.RelayRoot)
	if status != "ambiguous" {
		t.Fatalf("departed watcher remained unrecoverable: %s", status)
	}
}
func TestPrincipalReviewPollCannotRelabelRecipient(t *testing.T) {
	d := principalReviewFixture(t)
	ctx := context.Background()
	fences := unattendedbridge.DispatchFenceStore{Root: t.TempDir()}
	commandID := domain.MustNewID("lifecycle")
	fence, err := fences.Mint(commandID, "receiver", 1, time.Now())
	if err != nil {
		t.Fatal(err)
	}
	id := fence.Fence
	n := principalReviewSendBegin(t, d, id)
	if err := d.MarkDelivered(ctx, id, n); err != nil {
		t.Fatal(err)
	}
	if _, err := d.AckBound(ctx, id, "receiver", n); err != nil {
		t.Fatal(err)
	}
	driver := unattendedbridge.BoundTerminalDriver{Messages: d, Fences: fences}
	result, err := driver.Poll(ctx, lifecycle.ActorEndpoint{EndpointID: "different-recipient", ProviderSessionID: "other-session", BindingID: "other-binding", LeaseEpoch: 2, Generation: 2}, lifecycle.Injection{CommandID: commandID, ProviderTurnID: id, ProviderSessionID: "other-session"})
	if err == nil && result != nil {
		t.Fatalf("receipt for receiver relabelled as other endpoint: %+v", result.Receipt)
	}
}

func TestPrincipalReviewActualAckCLIRefusesMissingReceivedAttempt(t *testing.T) {
	d := principalReviewFixture(t)
	ctx := context.Background()
	mid := "msg_go_delayed_cli"
	n := principalReviewSendBegin(t, d, mid)
	if err := d.MarkDelivered(ctx, mid, n); err != nil {
		t.Fatal(err)
	}
	queue := filepath.Join(t.TempDir(), "queue")
	store, err := openBridgeStore(queue)
	if err != nil {
		t.Fatal(err)
	}
	endpoint := lifecycle.ActorEndpoint{EndpointID: "endpoint_review", OrganizationID: "org-review", ProjectID: "project-review", Seat: "sparring", BindingID: "binding-review", LeaseEpoch: 1, Generation: 1, ProviderSessionID: "recipient-session"}
	command := lifecycle.NewCommand(endpoint, lifecycle.CommandStatusProbe, "evidence-review", "Report existing status", time.Now())
	if err = store.PutCommand(command); err != nil {
		t.Fatal(err)
	}
	if err = store.AppendEvent(lifecycle.ControlEvent{CommandID: command.CommandID, To: lifecycle.StateRequestRecorded, Reason: "isolated CLI review"}); err != nil {
		t.Fatal(err)
	}
	if err = store.PutInjection(command.CommandID, lifecycle.Injection{CommandID: command.CommandID, ProviderSessionID: "recipient-session", ProviderTurnID: mid, DispatchedAt: time.Now()}); err != nil {
		t.Fatal(err)
	}
	host, err := os.Hostname()
	if err != nil {
		t.Fatal(err)
	}
	newer, err := d.BeginDelivery(ctx, mid, fmt.Sprintf("%s:%d", host, os.Getpid()))
	if err != nil {
		t.Fatal(err)
	}
	if newer.DeliveryAttempts != 2 {
		t.Fatalf("second attempt not created: %+v", newer)
	}
	if err = d.MarkDelivered(ctx, mid, newer.DeliveryAttempts); err != nil {
		t.Fatal(err)
	}
	// This is the actual command entrypoint. No received attempt is supplied.
	// It must not turn a delayed/unbound acknowledgement into current consumption.
	callErr := bridgeAckCommand([]string{"--store-root", queue, "--command-id", command.CommandID, "--relay-message-id", mid, "--by-instance", "receiver", "--relay-root", d.RelayRoot, "--zeo-bin", d.ZeoBin})
	status, err := d.MessageStatus(ctx, mid)
	if err != nil {
		t.Fatal(err)
	}
	if callErr == nil || status.AcknowledgementKind == "consumed" {
		t.Fatalf("actual CLI accepted no received attempt and certified current delivery: err=%v status=%+v", callErr, status)
	}
}

func principalReviewConsumedFence(t *testing.T) (unattendedbridge.BoundTerminalDriver, lifecycle.ActorEndpoint, lifecycle.Injection) {
	t.Helper()
	d := principalReviewFixture(t)
	fences := unattendedbridge.DispatchFenceStore{Root: t.TempDir()}
	commandID := domain.MustNewID("lifecycle")
	fence, err := fences.Mint(commandID, "receiver", 1, time.Now())
	if err != nil {
		t.Fatal(err)
	}
	n := principalReviewSendBegin(t, d, fence.Fence)
	ctx := context.Background()
	if err = d.MarkDelivered(ctx, fence.Fence, n); err != nil {
		t.Fatal(err)
	}
	if _, err = d.AckBound(ctx, fence.Fence, "receiver", n); err != nil {
		t.Fatal(err)
	}
	return unattendedbridge.BoundTerminalDriver{Messages: d, Fences: fences},
		lifecycle.ActorEndpoint{EndpointID: "receiver", ProviderSessionID: "recipient-session", BindingID: "binding-review", LeaseEpoch: 1, Generation: 1},
		lifecycle.Injection{CommandID: commandID, ProviderTurnID: fence.Fence, ProviderSessionID: "recipient-session", DispatchedAt: time.Now()}
}
func TestPrincipalReviewPollCannotRelabelProviderSession(t *testing.T) {
	driver, endpoint, injection := principalReviewConsumedFence(t)
	endpoint.ProviderSessionID = "a-different-provider-session"
	result, err := driver.Poll(context.Background(), endpoint, injection)
	if err == nil && result != nil {
		t.Fatalf("receipt for original provider session relabelled: %+v", result.Receipt)
	}
}
func TestPrincipalReviewUnsentNewFenceDoesNotHideOldReceipt(t *testing.T) {
	driver, endpoint, injection := principalReviewConsumedFence(t)
	// Inject can mint a fence then fail before transport; this is not a new receipt.
	_, err := driver.Fences.Mint(injection.CommandID, endpoint.EndpointID, endpoint.Generation, time.Now())
	if err != nil {
		t.Fatal(err)
	}
	result, err := driver.Poll(context.Background(), endpoint, injection)
	if err != nil || result == nil {
		t.Fatalf("valid older receipt hidden by unsent new fence: result=%+v err=%v", result, err)
	}
}
func TestPrincipalReviewManagedRootOverridesAmbientOnlyExplicitly(t *testing.T) {
	intended := principalReviewFixture(t)
	corpus := principalReviewFixture(t)
	decoy := principalReviewFixture(t)
	corpus.ManagedRelayRoot = filepath.Join(intended.RelayRoot, "executions", "relay")
	if err := os.Chmod(corpus.ManagedRelayRoot, 0700); err != nil {
		t.Fatal(err)
	}
	t.Setenv("ZEO_RELAY_ROOT", filepath.Join(decoy.RelayRoot, "executions", "relay"))
	if err := corpus.SendMessage(context.Background(), "msg_go_managed", "sender", "receiver", "canary", "explicit managed binding"); err != nil {
		t.Fatal(err)
	}
	result := principalReviewPython(t, `
import sys,json
from pathlib import Path
from zero_employee import relay
print(json.dumps([relay.message_path(Path(p),"msg_go_managed").exists() for p in sys.argv[1:]]))
`, intended.RelayRoot, corpus.RelayRoot, decoy.RelayRoot)
	if result != "[true, false, false]" {
		t.Fatalf("explicit managed root did not select sole canonical ledger: %s", result)
	}
}

func TestPrincipalReviewActualAckCLIReceivedContract(t *testing.T) {
	for _, tc := range []struct {
		name                                                 string
		supplied                                             string
		retry, wrongMessage, noInjection, newFence, readOnly bool
		wantOK, wantConsumed                                 bool
	}{
		{name: "valid", supplied: "1", wantOK: true, wantConsumed: true},
		{name: "valid_idempotent", supplied: "1", wantOK: true, wantConsumed: true},
		{name: "stale_received_token", supplied: "1", retry: true},
		{name: "current_received_token", supplied: "2", retry: true, wantOK: true, wantConsumed: true},
		{name: "wrong_message", supplied: "1", wrongMessage: true},
		{name: "no_injection", supplied: "1", noInjection: true},
		{name: "read_only", readOnly: true, wantOK: true},
		{name: "older_dispatched_fence", supplied: "1", newFence: true, wantOK: true, wantConsumed: true},
	} {
		t.Run(tc.name, func(t *testing.T) {
			d := principalReviewFixture(t)
			ctx := context.Background()
			queue := filepath.Join(t.TempDir(), "queue")
			store, err := openBridgeStore(queue)
			if err != nil {
				t.Fatal(err)
			}
			ep := lifecycle.ActorEndpoint{EndpointID: "endpoint_review", OrganizationID: "org-review", ProjectID: "project-review", Seat: "sparring", BindingID: "binding-review", LeaseEpoch: 1, Generation: 1, ProviderSessionID: "recipient-session"}
			command := lifecycle.NewCommand(ep, lifecycle.CommandStatusProbe, "evidence-review", "Report existing status", time.Now())
			if err = store.PutCommand(command); err != nil {
				t.Fatal(err)
			}
			if err = store.AppendEvent(lifecycle.ControlEvent{CommandID: command.CommandID, To: lifecycle.StateRequestRecorded, Reason: "isolated CLI review"}); err != nil {
				t.Fatal(err)
			}
			fences := unattendedbridge.DispatchFenceStore{Root: fenceRootFor(queue)}
			fence, err := fences.Mint(command.CommandID, ep.EndpointID, ep.Generation, time.Now())
			if err != nil {
				t.Fatal(err)
			}
			mid := fence.Fence
			n := principalReviewSendBegin(t, d, mid)
			if err = d.MarkDelivered(ctx, mid, n); err != nil {
				t.Fatal(err)
			}
			if !tc.noInjection {
				if err = store.PutInjection(command.CommandID, lifecycle.Injection{CommandID: command.CommandID, ProviderSessionID: ep.ProviderSessionID, ProviderTurnID: mid, DispatchedAt: time.Now()}); err != nil {
					t.Fatal(err)
				}
				from := lifecycle.StateRequestRecorded
				for _, to := range []lifecycle.ControlState{lifecycle.StateControlPending, lifecycle.StateControlDispatching, lifecycle.StateControlInjected} {
					if err = store.AppendEvent(lifecycle.ControlEvent{CommandID: command.CommandID, From: from, To: to, Reason: "isolated recorded dispatch", ProviderTurnID: mid}); err != nil {
						t.Fatal(err)
					}
					from = to
				}
			}
			if tc.retry {
				host, e := os.Hostname()
				if e != nil {
					t.Fatal(e)
				}
				second, e := d.BeginDelivery(ctx, mid, fmt.Sprintf("%s:%d", host, os.Getpid()))
				if e != nil {
					t.Fatal(e)
				}
				if second.DeliveryAttempts != 2 {
					t.Fatalf("retry=%+v", second)
				}
				if e = d.MarkDelivered(ctx, mid, 2); e != nil {
					t.Fatal(e)
				}
			}
			if tc.newFence {
				if _, e := fences.Mint(command.CommandID, ep.EndpointID, ep.Generation, time.Now()); e != nil {
					t.Fatal(e)
				}
			}
			target := mid
			if tc.wrongMessage {
				target = "msg_go_unrelated"
				attempt := principalReviewSendBegin(t, d, target)
				if e := d.MarkDelivered(ctx, target, attempt); e != nil {
					t.Fatal(e)
				}
			}
			args := []string{"--store-root", queue, "--command-id", command.CommandID}
			if !tc.readOnly {
				args = append(args, "--relay-message-id", target, "--by-instance", "receiver", "--received-delivery-attempt", tc.supplied, "--relay-root", d.RelayRoot, "--zeo-bin", d.ZeoBin)
			}
			callErr := bridgeAckCommand(args)
			if (callErr == nil) != tc.wantOK {
				t.Errorf("actual ack CLI err=%v wantOK=%v", callErr, tc.wantOK)
			}
			status, e := d.MessageStatus(ctx, target)
			if e != nil {
				t.Fatal(e)
			}
			if (status.AcknowledgementKind == "consumed") != tc.wantConsumed {
				t.Errorf("consumed=%s want=%v", status.AcknowledgementKind, tc.wantConsumed)
			}
			if tc.name == "valid_idempotent" && callErr == nil {
				if e = bridgeAckCommand(args); e != nil {
					t.Fatalf("repeat refused: %v", e)
				}
			}
		})
	}
}

func TestPrincipalReviewPollChecksCanonicalSessionWhenArgumentsAgree(t *testing.T) {
	driver, endpoint, injection := principalReviewConsumedFence(t)
	endpoint.ProviderSessionID = "other-session"
	injection.ProviderSessionID = "other-session"
	result, err := driver.Poll(context.Background(), endpoint, injection)
	if err == nil && result != nil {
		t.Fatalf("caller arguments agree but contradict canonical consumed incarnation: %+v", result.Receipt)
	}
}
