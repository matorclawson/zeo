// Independent Principal recovery and receiver-result review.
// Execute only inside isolated CI. Binding approval is a fixture; production
// relay CLI, durable files, Poll, receipt validation and Controller are real.
package main

import (
	"context"
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"reflect"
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
	t.Helper()
	now := time.Now().UTC()
	root := filepath.Join(t.TempDir(), "queue")
	store, err := lifecycle.NewStore(root)
	if err != nil {
		t.Fatal(err)
	}
	ep := lifecycle.ActorEndpoint{
		SchemaVersion: 1, EndpointID: domain.MustNewID("endpoint"), OrganizationID: "org-review",
		ProjectID: "project-review", Seat: "sparring", BindingID: "binding-review", LeaseEpoch: 3,
		RuntimeID: "runtime-review", Provider: lifecycle.ProviderClaude, ProviderSessionID: "recipient-session",
		Mode: lifecycle.ModeManagedStdio, ControllerID: domain.MustNewID("controller"), Generation: 2,
		Worktree: t.TempDir(), State: lifecycle.EndpointActive, RegisteredAt: now, OwnershipExpiresAt: now.Add(time.Hour),
		Capabilities: lifecycle.EndpointCapabilities{InjectIdleTurn: lifecycle.CapabilitySupported, ObserveAcceptance: lifecycle.CapabilitySupported, ObserveConsumption: lifecycle.CapabilitySupported},
	}
	if err = store.PutGenericEndpoint(ep); err != nil {
		t.Fatal(err)
	}
	command := lifecycle.NewCommand(ep, lifecycle.CommandStatusProbe, "review-exact-result", "Report durable receiver status", now)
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
	if state.Receipt == nil || !reflect.DeepEqual(*state.Receipt, f.receipt) {
		t.Fatalf("recovery changed or lost canonical receiver receipt: %+v", state.Receipt)
	}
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
