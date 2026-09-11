package unattendedbridge

import (
	"context"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/nativecourier"
	"testing"
	"time"
)

type rootRebindingResolver func(lifecycle.ActorEndpoint) (NativeTarget, error)

func (f rootRebindingResolver) ResolveNativeTarget(e lifecycle.ActorEndpoint) (NativeTarget, error) {
	return f(e)
}

type rootFrozenRelay struct {
	RelayMessageBridge
	current string
	frozen  string
	marked  bool
}

func (r *rootFrozenRelay) SendMessage(context.Context, string, string, string, string, string) error {
	return nil
}
func (r *rootFrozenRelay) BeginDelivery(context.Context, string, string) (RelayBeginDeliveryResult, error) {
	v := r.frozen
	return RelayBeginDeliveryResult{DeliveryAttempts: 1, DeliveryIncarnation: &v}, nil
}
func (r *rootFrozenRelay) CurrentIncarnationOf(context.Context, string) (*string, error) {
	v := r.current
	return &v, nil
}
func (r *rootFrozenRelay) MarkDelivered(context.Context, string, uint64) error {
	r.marked = true
	return nil
}
func (r *rootFrozenRelay) MarkDeliveryFailed(context.Context, string, uint64, string) error {
	return nil
}

func TestRootNativeDriverRevalidatesAfterDiscovery(t *testing.T) {
	for _, mutation := range []string{"unchanged_control", "recipient_replaced_during_discovery", "authority_revoked_during_discovery"} {
		t.Run(mutation, func(t *testing.T) {
			now := time.Date(2026, 9, 10, 12, 0, 0, 0, time.UTC)
			courier := &fakeCourierSender{outcome: nativecourier.Outcome{Kind: nativecourier.OutcomeSuccess, MessageID: "wrongly-sent"}}
			driver, endpoint := courierDriverAt(t, now, courier, fakeNativeTargetResolver{target: NativeTarget{Reference: "native-original [123abc]", TmuxLocation: fixtureTmuxLocationForPaneID58}})
			endpoint.Provider = lifecycle.ProviderClaude
			endpoint.Mode = lifecycle.ModeUnmanaged
			endpoint.Capabilities.SteerActiveTurn = lifecycle.CapabilityUnsupported
			endpoint.Capabilities.ObserveContext = lifecycle.CapabilityUnsupported
			endpoint.Capabilities.TerminateSession = lifecycle.CapabilityUnsupported
			target := validBoundTarget()
			target.SeatInstanceID = endpoint.EndpointID
			driver.Targets = fixedTarget{target: target}
			mustValid(t, endpoint, now)
			endpoint.RelayInstanceID = "registered-receiver"
			relay := &rootFrozenRelay{current: endpoint.ProviderSessionID, frozen: endpoint.ProviderSessionID}
			driver.Messages = relay
			driver.RelaySenderInstanceID = "registered-sender"
			authorities := fixedRecipients{endpoint.EndpointID: WriteAuthorityWorkspaceWrite}
			driver.Recipients = authorities
			command := lifecycle.NewCommand(endpoint, lifecycle.CommandCoordinationUpdate, "authority_ref", "coordination", now)
			driver.NativeTargets = rootRebindingResolver(func(lifecycle.ActorEndpoint) (NativeTarget, error) {
				if mutation == "recipient_replaced_during_discovery" {
					relay.current = "replacement-session"
				} else if mutation == "authority_revoked_during_discovery" {
					authorities[endpoint.EndpointID] = WriteAuthorityNone
				}
				return NativeTarget{Reference: "native-after-discovery [123abc]", TmuxLocation: fixtureTmuxLocationForPaneID58}, nil
			})
			_, err := driver.Inject(context.Background(), endpoint, command, `"provider_turn_id":"`+receiptFencePlaceholder+`"`)
			if mutation == "unchanged_control" {
				if err != nil || len(courier.dispatches) != 1 || !relay.marked {
					t.Fatalf("baseline failed: sends=%d marked=%v err=%v", len(courier.dispatches), relay.marked, err)
				}
				return
			}
			if len(courier.dispatches) != 0 || relay.marked {
				t.Fatalf("external send after discovery invalidated frozen target/authority: sends=%d marked=%v err=%v", len(courier.dispatches), relay.marked, err)
			}
			if err == nil {
				t.Fatal("expected refusal before courier effect")
			}
		})
	}
}
