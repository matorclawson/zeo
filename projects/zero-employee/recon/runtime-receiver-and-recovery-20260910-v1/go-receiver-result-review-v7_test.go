// Independent Principal recovery and receiver-result review.
// Execute only inside isolated CI. Binding approval is a fixture; production
// relay CLI, durable files, Poll, receipt validation and Controller are real.
package main

import (
	"context"
	"encoding/json"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"reflect"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge"
)

type principalResultBinding struct{}

func (principalResultBinding) VerifyBinding(lifecycle.ActorEndpoint) error { return nil }

type principalResultFixture struct {
	store     *lifecycle.Store
	root      string
	endpoint  lifecycle.ActorEndpoint
	command   lifecycle.LifecycleCommand
	injection lifecycle.Injection
	receipt   lifecycle.ActorReceipt
	now       time.Time
}

func principalNewResultFixture(t *testing.T) principalResultFixture {
	return principalNewResultFixtureForKind(t, lifecycle.CommandStatusProbe)
}
func principalNewResultFixtureForKind(t *testing.T, kind lifecycle.CommandKind) principalResultFixture {
	t.Helper()
	now := time.Now().UTC()
	root := filepath.Join(t.TempDir(), "queue")
	store, err := lifecycle.NewStore(root)
	if err != nil {
		t.Fatal(err)
	}
	ep := lifecycle.ActorEndpoint{
		SchemaVersion: 1, EndpointID: domain.MustNewID("endpoint"), OrganizationID: "org-review",
		RelayInstanceID: "receiver",
		ProjectID:       "project-review", Seat: "sparring", BindingID: "binding-review", LeaseEpoch: 3,
		RuntimeID: "runtime-review", Provider: lifecycle.ProviderClaude, ProviderSessionID: "recipient-session",
		Mode: lifecycle.ModeManagedStdio, ControllerID: domain.MustNewID("controller"), Generation: 2,
		Worktree: t.TempDir(), State: lifecycle.EndpointActive, RegisteredAt: now, OwnershipExpiresAt: now.Add(time.Hour),
		Capabilities: lifecycle.EndpointCapabilities{InjectIdleTurn: lifecycle.CapabilitySupported, ObserveAcceptance: lifecycle.CapabilitySupported, ObserveConsumption: lifecycle.CapabilitySupported},
	}
	if err = store.PutGenericEndpoint(ep); err != nil {
		t.Fatal(err)
	}
	command := lifecycle.NewCommand(ep, kind, "review-exact-result", "Report durable receiver status", now)
	command.RotationID = domain.MustNewID("rotation")
	if err = store.PutCommand(command); err != nil {
		t.Fatal(err)
	}
	fences := unattendedbridge.DispatchFenceStore{Root: fenceRootFor(root)}
	fence, err := fences.Mint(command.CommandID, ep.EndpointID, ep.Generation, now)
	if err != nil {
		t.Fatal(err)
	}
	injection := lifecycle.Injection{CommandID: command.CommandID, ProviderSessionID: ep.ProviderSessionID, ProviderTurnID: fence.Fence, DispatchedAt: now}
	if err = store.PutInjection(command.CommandID, injection); err != nil {
		t.Fatal(err)
	}
	from := lifecycle.ControlState("")
	for _, to := range []lifecycle.ControlState{lifecycle.StateRequestRecorded, lifecycle.StateControlPending, lifecycle.StateControlDispatching, lifecycle.StateControlInjected} {
		if err = store.AppendEvent(lifecycle.ControlEvent{CommandID: command.CommandID, From: from, To: to, Reason: "isolated recorded dispatch", ProviderTurnID: fence.Fence}); err != nil {
			t.Fatal(err)
		}
		from = to
	}
	receipt := lifecycle.ActorReceipt{
		SchemaVersion: 1, ReceiptID: "controlreceipt_principal_review_exact", CommandID: command.CommandID,
		BindingID: ep.BindingID, LeaseEpoch: ep.LeaseEpoch, EndpointID: ep.EndpointID, EndpointGeneration: ep.Generation,
		ProviderSessionID: ep.ProviderSessionID, ProviderTurnID: fence.Fence, ConsumedAt: now,
		Result: "STATUS_REPORTED", SafeBoundary: "receiver is idle with no pending mutation", NextAction: "await reviewed next command",
		StatusReport: json.RawMessage(`{"OUTCOME":"ready","count":7,"nested":{"value":"receiver-owned"}}`),
	}
	return principalResultFixture{store, root, ep, command, injection, receipt, now}
}
func (f principalResultFixture) controller(t *testing.T, driver lifecycle.Driver) *lifecycle.Controller {
	t.Helper()
	store, err := lifecycle.NewStore(f.root)
	if err != nil {
		t.Fatal(err)
	}
	return &lifecycle.Controller{Store: store, Drivers: map[lifecycle.Provider]lifecycle.Driver{lifecycle.ProviderClaude: driver}, Bindings: principalResultBinding{}, Now: func() time.Time { return f.now }}
}

type principalResultNoEffectDriver struct{}

func (principalResultNoEffectDriver) Inject(context.Context, lifecycle.ActorEndpoint, lifecycle.LifecycleCommand, string) (lifecycle.Injection, error) {
	return lifecycle.Injection{}, fmt.Errorf("unexpected dispatch")
}
func (principalResultNoEffectDriver) Poll(context.Context, lifecycle.ActorEndpoint, lifecycle.Injection) (*lifecycle.ProviderResult, error) {
	return nil, fmt.Errorf("unexpected poll after persisted consumption")
}

func TestPrincipalReviewConsumedTransitionRecoversToCompletion(t *testing.T) {
	f := principalNewResultFixture(t)
	if err := f.store.PutReceipt(f.command.CommandID, f.receipt); err != nil {
		t.Fatal(err)
	}
	if err := f.store.AppendEvent(lifecycle.ControlEvent{CommandID: f.command.CommandID, From: lifecycle.StateControlInjected, To: lifecycle.StateControlConsumed, Reason: "receipt persisted and consumption committed before process crash", ProviderTurnID: f.injection.ProviderTurnID}); err != nil {
		t.Fatal(err)
	}
	persisted, err := f.store.Status(f.command.CommandID)
	if err != nil || persisted.Receipt == nil {
		t.Fatalf("missing persisted fixture receipt: %v", err)
	}
	restarted := f.controller(t, principalResultNoEffectDriver{})
	if err := restarted.Tick(context.Background()); err != nil {
		t.Fatal(err)
	}
	state, err := restarted.Status(f.command.CommandID)
	if err != nil {
		t.Fatal(err)
	}
	if state.State != lifecycle.StateCompleted {
		t.Fatalf("restart left durable valid STATUS_REPORTED receipt at %s; want COMPLETED without redispatch", state.State)
	}
	if state.Receipt == nil || !reflect.DeepEqual(state.Receipt, persisted.Receipt) {
		t.Fatalf("recovery changed or lost canonical receiver receipt: %+v", state.Receipt)
	}
	principalReceiptEqual(t, f.receipt, *state.Receipt)
}

func TestPrincipalReviewConsumedTransitionCannotBlessInvalidReceipt(t *testing.T) {
	f := principalNewResultFixture(t)
	f.receipt.BindingID = "foreign-binding"
	if err := f.store.PutReceipt(f.command.CommandID, f.receipt); err != nil {
		t.Fatal(err)
	}
	if err := f.store.AppendEvent(lifecycle.ControlEvent{CommandID: f.command.CommandID, From: lifecycle.StateControlInjected, To: lifecycle.StateControlConsumed, Reason: "isolated invalid persisted receipt must not be promoted", ProviderTurnID: f.injection.ProviderTurnID}); err != nil {
		t.Fatal(err)
	}
	restarted := f.controller(t, principalResultNoEffectDriver{})
	_ = restarted.Tick(context.Background())
	state, err := restarted.Status(f.command.CommandID)
	if err != nil {
		t.Fatal(err)
	}
	if state.State == lifecycle.StateCompleted {
		t.Fatal("recovery promoted receipt contradicting canonical binding")
	}
}
func TestPrincipalReviewConsumedTransitionWithoutReceiptNeverCompletes(t *testing.T) {
	f := principalNewResultFixture(t)
	if err := f.store.AppendEvent(lifecycle.ControlEvent{CommandID: f.command.CommandID, From: lifecycle.StateControlInjected, To: lifecycle.StateControlConsumed, Reason: "isolated missing receipt", ProviderTurnID: f.injection.ProviderTurnID}); err != nil {
		t.Fatal(err)
	}
	restarted := f.controller(t, principalResultNoEffectDriver{})
	_ = restarted.Tick(context.Background())
	state, err := restarted.Status(f.command.CommandID)
	if err != nil {
		t.Fatal(err)
	}
	if state.State == lifecycle.StateCompleted {
		t.Fatal("recovery fabricated completion without receipt")
	}
}

func TestPrincipalReviewResultFixtureMetadata(t *testing.T) {
	// This exercises no bridge behavior; it catches a malformed review fixture.
	f := principalNewResultFixture(t)
	if err := f.endpoint.Validate(f.now); err != nil {
		t.Fatal(err)
	}
	if err := f.command.Validate(f.endpoint); err != nil {
		t.Fatal(err)
	}
	if err := f.receipt.Validate(f.command, f.endpoint, f.injection.ProviderTurnID); err != nil {
		t.Fatal(err)
	}
	if _, err := os.Stat(f.root); err != nil {
		t.Fatal(err)
	}
}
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

func principalReadyReceiver(t *testing.T) (principalResultFixture, relayAuthorityDirectory, *unattendedbridge.BoundTerminalDriver) {
	t.Helper()
	f := principalNewResultFixture(t)
	d := principalReviewFixture(t)
	n := principalReviewSendBegin(t, d, f.injection.ProviderTurnID)
	if err := d.MarkDelivered(context.Background(), f.injection.ProviderTurnID, n); err != nil {
		t.Fatal(err)
	}
	driver := &unattendedbridge.BoundTerminalDriver{Messages: d, Fences: unattendedbridge.DispatchFenceStore{Root: fenceRootFor(f.root)}}
	return f, d, driver
}
func principalSubmitResult(d relayAuthorityDirectory, f principalResultFixture, verb string, attempt uint64, receipt lifecycle.ActorReceipt) error {
	b, err := json.Marshal(receipt)
	if err != nil {
		return err
	}
	_, err = d.runRelay(context.Background(), verb, "--message", f.injection.ProviderTurnID, "--instance", "receiver", "--delivery-attempt", fmt.Sprint(attempt), "--dispatch-fence", f.injection.ProviderTurnID, "--receipt-json", string(b), "--json")
	return err
}
func principalReceiptEqual(t *testing.T, want, got lifecycle.ActorReceipt) {
	t.Helper()
	a, err := json.Marshal(want)
	if err != nil {
		t.Fatal(err)
	}
	b, err := json.Marshal(got)
	if err != nil {
		t.Fatal(err)
	}
	var av, bv any
	if err = json.Unmarshal(a, &av); err != nil {
		t.Fatal(err)
	}
	if err = json.Unmarshal(b, &bv); err != nil {
		t.Fatal(err)
	}
	if !reflect.DeepEqual(av, bv) {
		t.Fatalf("receiver payload changed\nwant %s\ngot %s", a, b)
	}
}
func TestPrincipalReviewReceiverBothOrdersAndRestart(t *testing.T) {
	for _, order := range []string{"ack-first", "result-first", "combined"} {
		t.Run(order, func(t *testing.T) {
			f, d, driver := principalReadyReceiver(t)
			ctx := context.Background()
			if order == "combined" {
				if err := principalSubmitResult(d, f, "submit-result", 1, f.receipt); err != nil {
					t.Fatal(err)
				}
			} else {
				if order == "ack-first" {
					if _, err := d.AckBound(ctx, f.injection.ProviderTurnID, "receiver", 1); err != nil {
						t.Fatal(err)
					}
				} else {
					if err := principalSubmitResult(d, f, "submit-business-result", 1, f.receipt); err != nil {
						t.Fatal(err)
					}
				}
				r, err := driver.Poll(ctx, f.endpoint, f.injection)
				if err != nil || r != nil {
					t.Fatalf("completed with only one half: result=%+v err=%v", r, err)
				}
				if order == "ack-first" {
					if err := principalSubmitResult(d, f, "submit-business-result", 1, f.receipt); err != nil {
						t.Fatal(err)
					}
				} else {
					if _, err := d.AckBound(ctx, f.injection.ProviderTurnID, "receiver", 1); err != nil {
						t.Fatal(err)
					}
				}
			}
			r, err := driver.Poll(ctx, f.endpoint, f.injection)
			if err != nil || r == nil {
				t.Fatalf("both records did not complete Poll: result=%+v err=%v", r, err)
			}
			principalReceiptEqual(t, f.receipt, r.Receipt)
			if err = f.store.PutReceipt(f.command.CommandID, r.Receipt); err != nil {
				t.Fatal(err)
			}
			// Persist succeeded but consumption transition has not happened: restart.
			restarted := f.controller(t, driver)
			if err = restarted.Tick(ctx); err != nil {
				t.Fatalf("restart after PutReceipt: %v", err)
			}
			s, err := restarted.Status(f.command.CommandID)
			if err != nil {
				t.Fatal(err)
			}
			if s.State != lifecycle.StateCompleted || s.Receipt == nil {
				t.Fatalf("state=%s receipt=%+v", s.State, s.Receipt)
			}
			principalReceiptEqual(t, f.receipt, *s.Receipt)
		})
	}
}
func TestPrincipalReviewReceiverRepeatConflictAndArchive(t *testing.T) {
	f, d, driver := principalReadyReceiver(t)
	ctx := context.Background()
	if err := principalSubmitResult(d, f, "submit-result", 1, f.receipt); err != nil {
		t.Fatal(err)
	}
	before, err := d.MessageStatus(ctx, f.injection.ProviderTurnID)
	if err != nil {
		t.Fatal(err)
	}
	if err = principalSubmitResult(d, f, "submit-result", 1, f.receipt); err != nil {
		t.Fatal(err)
	}
	after, err := d.MessageStatus(ctx, f.injection.ProviderTurnID)
	if err != nil {
		t.Fatal(err)
	}
	if !reflect.DeepEqual(before, after) {
		a, _ := json.Marshal(before)
		b, _ := json.Marshal(after)
		t.Errorf("identical repeat changed canonical record before=%s after=%s", a, b)
	}
	conflict := f.receipt
	conflict.NextAction = "conflicting instruction"
	if err = principalSubmitResult(d, f, "submit-result", 1, conflict); err == nil {
		t.Fatal("conflicting repeat silently accepted")
	}
	after, err = d.MessageStatus(ctx, f.injection.ProviderTurnID)
	if err != nil {
		t.Fatal(err)
	}
	if !reflect.DeepEqual(before, after) {
		a, _ := json.Marshal(before)
		b, _ := json.Marshal(after)
		t.Errorf("conflicting repeat changed canonical record before=%s after=%s", a, b)
	}
	host, err := os.Hostname()
	if err != nil {
		t.Fatal(err)
	}
	begun, err := d.BeginDelivery(ctx, f.injection.ProviderTurnID, fmt.Sprintf("%s:%d", host, os.Getpid()))
	if err != nil {
		t.Fatal(err)
	}
	if begun.DeliveryAttempts != 2 {
		t.Fatalf("attempt=%d", begun.DeliveryAttempts)
	}
	if err = d.MarkDelivered(ctx, f.injection.ProviderTurnID, 2); err != nil {
		t.Fatal(err)
	}
	r, err := driver.Poll(ctx, f.endpoint, f.injection)
	if err != nil || r != nil {
		t.Fatalf("older result treated current after new delivery: %+v %v", r, err)
	}
	if err = principalSubmitResult(d, f, "submit-result", 1, f.receipt); err == nil {
		t.Fatal("stale receiver attempt accepted")
	}
	second := f.receipt
	second.ReceiptID = "controlreceipt_second"
	second.NextAction = "second attempt received"
	if err = principalSubmitResult(d, f, "submit-result", 2, second); err != nil {
		t.Fatal(err)
	}
	raw := principalReviewPython(t, `
import json,sys
from pathlib import Path
from zero_employee import relay
m=relay.load_message(Path(sys.argv[1]),sys.argv[2])
h=m.business_result_history
assert len(h)==1,h
assert h[0]["delivery_attempt"]==1,h
print(h[0]["receipt_json"])
`, d.RelayRoot, f.injection.ProviderTurnID)
	var old lifecycle.ActorReceipt
	if err = json.Unmarshal([]byte(raw), &old); err != nil {
		t.Fatal(err)
	}
	principalReceiptEqual(t, f.receipt, old)
}
func TestPrincipalReviewReceiverInvalidIdentityNeverReconstructed(t *testing.T) {
	for _, field := range []string{"binding", "epoch", "endpoint", "session", "command", "turn", "result"} {
		t.Run(field, func(t *testing.T) {
			f, d, driver := principalReadyReceiver(t)
			bad := f.receipt
			switch field {
			case "binding":
				bad.BindingID = "foreign-binding"
			case "epoch":
				bad.LeaseEpoch++
			case "endpoint":
				bad.EndpointID = domain.MustNewID("endpoint")
			case "session":
				bad.ProviderSessionID = "foreign-session"
			case "command":
				bad.CommandID = domain.MustNewID("lifecycle")
			case "turn":
				bad.ProviderTurnID = "foreign-fence"
			case "result":
				bad.Result = "COMMAND_COMPLETED"
			}
			if err := principalSubmitResult(d, f, "submit-result", 1, bad); err != nil {
				return
			}
			c := f.controller(t, driver)
			_ = c.Tick(context.Background())
			s, err := c.Status(f.command.CommandID)
			if err != nil {
				t.Fatal(err)
			}
			if s.State == lifecycle.StateCompleted || s.Receipt != nil {
				t.Fatalf("invalid receiver %s reconstructed into valid receipt: %+v", field, s)
			}
		})
	}
}

type principalHandoverReview struct {
	calls int
	deny  bool
}

func (h *principalHandoverReview) VerifyHandover(ep lifecycle.ActorEndpoint, r lifecycle.ActorReceipt) error {
	h.calls++
	if ep.EndpointID != r.EndpointID || r.HandoverRef != "handover_principal_review" || r.HandoverDigest != "sha256:independent-review" {
		return fmt.Errorf("wrong handover evidence delivered to verifier")
	}
	if h.deny {
		return fmt.Errorf("review fixture verifier rejects handover")
	}
	return nil
}
func TestPrincipalReviewConsumedRecoveryPreservesKindAndHandoverGate(t *testing.T) {
	for _, tc := range []struct {
		name     string
		kind     lifecycle.CommandKind
		result   string
		verifier string
		want     lifecycle.ControlState
	}{
		{"status", lifecycle.CommandStatusProbe, "STATUS_REPORTED", "", lifecycle.StateCompleted},
		{"wrong_result_for_status", lifecycle.CommandStatusProbe, "COMMAND_COMPLETED", "", lifecycle.StateHeld},
		{"quiesce", lifecycle.CommandQuiesceAndHandover, "QUIESCE_ACCEPTED", "", lifecycle.StateQuiesceAccepted},
		{"handover_no_verifier", lifecycle.CommandQuiesceAndHandover, "HANDOVER_READY", "", lifecycle.StateHeld},
		{"handover_rejected", lifecycle.CommandQuiesceAndHandover, "HANDOVER_READY", "deny", lifecycle.StateHeld},
		{"handover_verified", lifecycle.CommandQuiesceAndHandover, "HANDOVER_READY", "allow", lifecycle.StateHandoverReady},
		{"review", lifecycle.CommandReviewHandover, "REVIEW_ACCEPTED", "", lifecycle.StateCompleted},
		{"successor", lifecycle.CommandOrientSuccessor, "SUCCESSOR_READY", "", lifecycle.StateCompleted},
	} {
		t.Run(tc.name, func(t *testing.T) {
			f := principalNewResultFixtureForKind(t, tc.kind)
			f.receipt.Result = tc.result
			if tc.result == "HANDOVER_READY" {
				f.receipt.HandoverRef = "handover_principal_review"
				f.receipt.HandoverDigest = "sha256:independent-review"
			}
			if err := f.store.PutReceipt(f.command.CommandID, f.receipt); err != nil {
				t.Fatal(err)
			}
			if err := f.store.AppendEvent(lifecycle.ControlEvent{CommandID: f.command.CommandID, From: lifecycle.StateControlInjected, To: lifecycle.StateControlConsumed, Reason: "isolated consumed recovery", ProviderTurnID: f.injection.ProviderTurnID}); err != nil {
				t.Fatal(err)
			}
			c := f.controller(t, principalResultNoEffectDriver{})
			h := &principalHandoverReview{deny: tc.verifier == "deny"}
			if tc.verifier != "" {
				c.Handovers = h
			}
			if err := c.Tick(context.Background()); err != nil {
				t.Fatal(err)
			}
			s, err := c.Status(f.command.CommandID)
			if err != nil {
				t.Fatal(err)
			}
			if s.State != tc.want {
				t.Fatalf("recovery state=%s want=%s", s.State, tc.want)
			}
			if tc.verifier != "" && h.calls != 1 {
				t.Fatalf("handover verifier calls=%d want1", h.calls)
			}
		})
	}
}
