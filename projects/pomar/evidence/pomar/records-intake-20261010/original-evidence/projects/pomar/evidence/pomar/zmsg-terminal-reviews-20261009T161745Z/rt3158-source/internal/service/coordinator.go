package service

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"log/slog"
	"os"
	"path/filepath"
	"reflect"
	"strings"
	"sync"
	"sync/atomic"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/autonomy"
	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/capabilities"
	"github.com/zeroemployeeorg/zero-employee/internal/contextledger"
	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
	"github.com/zeroemployeeorg/zero-employee/internal/memory"
	"github.com/zeroemployeeorg/zero-employee/internal/operator"
	"github.com/zeroemployeeorg/zero-employee/internal/outcomes"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/providers"
	"github.com/zeroemployeeorg/zero-employee/internal/providers/fake"
	"github.com/zeroemployeeorg/zero-employee/internal/reconcile"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/standingrecovery"
	"github.com/zeroemployeeorg/zero-employee/internal/store"
	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
)

type Coordinator struct {
	// Trusted development startup configuration only; no socket method accepts
	// this path. Empty refuses Pomar dispatch and never falls back to native Codex.
	PomarDevelopmentSocket      string
	DevelopmentMessageBootstrap bool
	PomarControllerConfigPath   string
	PomarControllerConfigSHA256 string
	pomarControllerConfig       *PomarControllerConfiguration
	pomarGatewayRun             pomarSSHRunner
	// Explicit owner-installed authenticated route, never accepted over a socket
	// or from actor tool data. Nil leaves the controller bridge disabled.
	PomarControllerGateway  lifecycle.PomarMessageGateway
	ReviewSettlementsPath   string
	ReviewSettlementsSHA256 string
	reviewSettlements       *lifecycle.ReviewSettlementRunner
	ReviewSourcesPath       string
	ReviewSourcesSHA256     string
	reviewSources           []reviewSource
	reviewSourceMu          sync.Mutex
	reviewSourceCursor      uint64
	// WorkLedgerStores is installed by protected runtime startup, keyed by
	// organization. Socket callers cannot supply or replace store configuration.
	WorkLedgerStores       map[string]*workledger.GitStore
	WorkLedgerConfigPath   string
	WorkLedgerConfigSHA256 string
	rulingSources          []rulingSource
	rulingTargets          map[string]string
	rulingSweepMu          sync.Mutex
	rulingSweepSource      uint64
	rulingSweepScopes      map[int]uint64
	rulingSweepRequests    map[string]uint64
	rulingCompletionMu     sync.Mutex
	rulingCompletionOrg    uint64
	rulingCompletionIDs    map[string]uint64
	// RecoveryScopes is fixed by protected startup configuration after admission.
	// It is never loaded from provider/worker request parameters.
	RecoveryScopes         map[string]standingrecovery.Store
	RecoveryProposalPath   string
	RecoveryProposalSHA256 string
	CIObservationPath      string
	CIObservationSHA256    string
	ciObservations         []ciObservationScope
	RuntimeRoot            string
	Debug                  bool
	Executable             string
	Logger                 *slog.Logger
	RuntimeFactory         func(fake.Mode) providers.IntelligenceRuntime
	LifecycleTick          time.Duration
	ProviderStartupTimeout time.Duration
	ShutdownBudget         time.Duration
	SupervisorBudget       time.Duration
	ClaudePermissionMode   string
	BuildIdentitySource    buildidentity.Source
	DocumentChangeProvider delivery.DocumentChangeProvider

	store *store.Store
	fence *Fence
	api   *APIServer
	// Operator, when set, serves operator methods on its own socket to the
	// gateway user alone (r3 §2); without it no operator method is served.
	Operator         *OperatorSocket
	operatorAPI      *APIServer
	OperatorHTTPS    *OperatorHTTPSConfig
	operatorHTTPSAPI *operator.PrivateHTTPServer
	MessageGateway   *OperatorSocket
	messageAPI       *APIServer
	// Seat, when set, serves the seat allow-list on its own socket to the
	// seats' user alone (r5 §2), for a runtime that runs as its own user.
	Seat                 *SeatSocket
	seatAPI              *APIServer
	lifecycle            *lifecycle.Controller
	deliveryQueue        *delivery.DeliveryQueue
	capacity             *lifecycle.CapacityController
	rotation             *lifecycle.RotationController
	supervision          *lifecycle.Supervisor
	autonomy             *autonomy.Engine
	autonomyQueue        *reconcile.Queue
	capabilities         *capabilities.Store
	contexts             *contextledger.Store
	memories             *memory.Store
	meetings             *meetings.Store
	outcomes             *outcomes.Store
	claude               *lifecycle.ClaudeDriver
	codex                *lifecycle.CodexDriver
	controllerInstanceID string
	outcomeAdmissionMu   sync.Mutex
	architectRestartMu   sync.Mutex
	// MessageReconciler is called after each Architect restart; nil leaves
	// reconciliation PENDING.
	MessageReconciler              MessageReconciler
	projectionMu                   sync.Mutex
	allocationMu                   sync.Mutex
	admissionMu                    sync.Mutex
	terminalNonceMu                sync.Mutex
	projectRelayMu                 sync.Mutex
	projectStatusSource            func(context.Context, string) ProjectStatus
	terminalNonces                 map[string]string
	terminalProofs                 map[string]seatprofile.Verification
	restorePending                 sync.Map
	tasks                          runtimeTasks
	providerCallbacks              runtimeCallbacks
	stopping                       atomic.Bool
	shutdownReport                 atomic.Pointer[ShutdownReport]
	endpointStarter                func(context.Context, lifecycle.ActorEndpoint) error
	afterAdmissionStep             func(string) error
	beforeAdmissionTerminal        func(string) error
	afterCodexAllocate             func(lifecycle.CodexAllocationIntent) error
	afterDevelopmentBootstrapStep  func(string) error
	beforeDevelopmentMessageCommit func()
	afterReservationCommit         func()
	afterOperatorHTTPSListen       func()
}

func (c *Coordinator) Run(ctx context.Context) (runErr error) {
	ctx, cancelRuntime := context.WithCancel(ctx)
	defer cancelRuntime()
	if err := c.prepareOperatorHTTPS(ctx); err != nil {
		return err
	}
	if c.Logger == nil {
		c.Logger = slog.New(slog.NewJSONHandler(os.Stderr, nil))
	}
	// An Architect restart reconciles in the organisation's named message
	// context (architect_messaging.go); a test may wire its own.
	if c.MessageReconciler == nil {
		c.MessageReconciler = architectMessageReconciler{c: c}
	}
	if c.Executable == "" {
		executable, err := os.Executable()
		if err != nil {
			return err
		}
		c.Executable = executable
	}
	if err := c.loadRecoveryProposals(); err != nil {
		return err
	}
	if err := c.validateDevelopmentMessageSockets(); err != nil {
		return err
	}
	if err := c.loadPomarControllerConfiguration(); err != nil {
		return err
	}
	if err := c.loadCIObservations(); err != nil {
		return err
	}
	if err := c.loadReviewSources(); err != nil {
		return err
	}
	if err := c.loadReviewSettlements(); err != nil {
		return err
	}
	if err := c.loadWorkLedgerStores(ctx); err != nil {
		return err
	}
	if c.RuntimeFactory == nil {
		c.RuntimeFactory = func(mode fake.Mode) providers.IntelligenceRuntime {
			runtime := fake.New(mode)
			runtime.Events = []providers.Event{{Kind: "fake.started", Payload: json.RawMessage(`{"source":"fake"}`)}}
			return runtime
		}
	}
	recordStore, err := store.New(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.store = recordStore
	fence, err := AcquireFence(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.fence = fence
	c.controllerInstanceID = fence.IncarnationID()
	fenceTransferred := false
	defer func() {
		if !fenceTransferred {
			_ = fence.Close()
		}
	}()
	lifecycleStore, err := lifecycle.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.claude = lifecycle.NewClaudeDriver("claude")
	c.claude.PermissionMode = c.ClaudePermissionMode
	c.claude.RuntimeRoot, c.claude.RelayRoot = c.RuntimeRoot, c.architectRelayRoot
	c.codex = lifecycle.NewCodexDriver("codex")
	c.codex.RuntimeRoot, c.codex.RelayRoot = c.RuntimeRoot, c.architectRelayRoot
	c.lifecycle = &lifecycle.Controller{AsyncProviderCalls: true, ProviderStartupExpired: c.startupExpired, ProviderStartupPending: func(id string) bool { _, pending := c.restorePending.Load(id); return pending }, Store: lifecycleStore, Drivers: map[lifecycle.Provider]lifecycle.Driver{lifecycle.ProviderClaude: c.claude, lifecycle.ProviderCodex: c.codex}, Bindings: lifecycle.OrganizationBindingVerifier{}, Handovers: lifecycle.GitHandoverVerifier{}, ControllerInstanceID: c.controllerInstanceID}
	c.lifecycle.RulingDeliveryVerifier = c.verifyRulingCommand
	c.lifecycle.MessageDeliveryVerifier = c.verifyMessageCommand
	if err := c.checkPomarControllerConfiguration(); err != nil {
		return err
	}
	c.lifecycle.EndpointDriver = func(ep lifecycle.ActorEndpoint) lifecycle.Driver {
		if ep.Seat == "pomar" && ep.ProjectID == "@organization" {
			return c.pomarDevelopmentDriver()
		}
		return nil
	}
	c.deliveryQueue = &delivery.DeliveryQueue{Root: c.RuntimeRoot, Execute: (delivery.DeliveryAuthorityStore{Root: c.RuntimeRoot}).Execute}
	c.capacity = &lifecycle.CapacityController{Store: lifecycleStore, Control: c.lifecycle}
	c.codex.CapacityObserver = c.observeCodexCapacity
	c.rotation = &lifecycle.RotationController{Store: lifecycleStore, Control: c.lifecycle, Provisioner: c, Cutover: lifecycle.OrganizationCutover{}, Stopper: c}
	c.supervision = &lifecycle.Supervisor{Store: lifecycleStore, Control: c.lifecycle, Rotation: c.rotation}
	autonomyStore, err := autonomy.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.capabilities = capabilities.NewStore(c.RuntimeRoot)
	c.lifecycle.DispatchLeases = c.capabilities
	c.meetings, err = meetings.NewStore(c.RuntimeRoot, c.capabilities)
	if err != nil {
		return err
	}
	c.outcomes, err = outcomes.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	// RULING-446 section 7's own read-time consumer (Master's sequencing
	// assignment on runtime-unattended-bridge's own escalation): meetings.
	// Store.ReleaseAction consults this Store for MC7's effect-execution
	// check and MC5's LinkRelease call, but ONLY when a caller also
	// supplies ReleaseActionRequest.ClaimedOutcomeID. Wiring c.outcomes
	// here makes the STORE side of that gate real in production for the
	// first time; NOTHING in this codebase yet populates ClaimedOutcomeID
	// on a real call, because no interpretation-admission producer caller
	// exists yet (RULING-446 section 7's own "first consumer," still
	// unwired) to originate an OutcomeID for c.releaseAction (below) to
	// pass through. That gap is named, not hidden by this field existing --
	// see internal/outcomes/doc.go's own account of it.
	c.meetings.Outcomes = c.outcomes
	c.contexts, err = contextledger.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.memories, err = memory.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.autonomy = &autonomy.Engine{Store: autonomyStore, Observers: map[string]autonomy.Observer{}, Dispatcher: autonomyDispatcher{lifecycle: c.lifecycle, capabilities: c.capabilities}, Now: func() time.Time { return time.Now().UTC() }}
	c.autonomyQueue, err = reconcile.New(4, time.Second, time.Minute, func(ctx context.Context, key string) error { return c.autonomy.Reconcile(ctx, key) })
	if err != nil {
		return err
	}

	defer func() {
		if !fenceTransferred {
			c.autonomyQueue.Close()
		}
	}()
	if c.LifecycleTick <= 0 {
		c.LifecycleTick = time.Second
	}
	if err := c.store.CleanupReservations(); err != nil {
		return err
	}
	if err := c.Recover(); err != nil {
		return err
	}
	c.api = NewAPIServer(c.RuntimeRoot, c.handle)
	if err := c.api.Listen(); err != nil {
		return err
	}
	defer c.api.Close()
	if c.Operator != nil {
		c.operatorAPI = NewOperatorServer(*c.Operator, c.handle)
		if err := c.operatorAPI.Listen(); err != nil {
			return err
		}
		defer c.operatorAPI.Close()
		go func() {
			if err := c.operatorAPI.Serve(ctx); err != nil {
				c.Logger.Error("operator socket stopped", "error", err)
			}
		}()
	}
	if c.MessageGateway != nil {
		c.messageAPI = NewOperatorServer(*c.MessageGateway, c.handle)
		if err := c.messageAPI.Listen(); err != nil {
			return err
		}
		defer c.messageAPI.Close()
		go func() {
			if err := c.messageAPI.Serve(ctx); err != nil {
				c.Logger.Error("message socket stopped", "error", err)
			}
		}()
	}
	if c.Seat != nil {
		c.seatAPI = NewSeatServer(*c.Seat, c.handle)
		if err := c.seatAPI.Listen(); err != nil {
			return err
		}
		defer c.seatAPI.Close()
		go func() {
			if err := c.seatAPI.Serve(ctx); err != nil {
				c.Logger.Error("seat socket stopped", "error", err)
			}
		}()
	}
	defer func() {
		c.stopping.Store(true)
		cancelRuntime()
		fenceTransferred = true
		runErr = errors.Join(runErr, c.shutdownWithinBudget())
	}()
	httpsResult := make(chan error, 1)
	if c.operatorHTTPSAPI != nil {
		if err := c.operatorHTTPSAPI.Listen(); err != nil {
			return err
		}
		if c.afterOperatorHTTPSListen != nil {
			c.afterOperatorHTTPSListen()
		}
		go func() {
			err := c.operatorHTTPSAPI.Serve()
			httpsResult <- err
			if err != nil {
				cancelRuntime()
			}
		}()
	}
	restored, err := c.launchLifecycleRestoration(ctx)
	if err != nil {
		c.Logger.Error("provider restoration unavailable; inspection remains available", "error", err)
	} else {
		go func() {
			select {
			case err := <-restored:
				if err != nil {
					c.Logger.Error("provider restoration incomplete", "error", err)
				}
			case <-ctx.Done():
			}
		}()
	}
	c.tasks.start(ctx, "supervisor-loop", 0, c.runLifecycleSupervisor)
	c.tasks.start(ctx, "delivery-loop", 0, c.runDeliveryQueue)
	c.tasks.start(ctx, "review-publication-loop", 0, c.runReviewPublication)
	c.tasks.start(ctx, "local-ci-loop", 0, c.runLocalCI)
	c.tasks.start(ctx, "fleet-ci-loop", 0, c.runFleetCI)
	c.tasks.start(ctx, "native-ci-loop", 0, c.runNativeCI)
	c.tasks.start(ctx, "project-monitor-loop", 0, c.runProjectMonitor)
	c.resendArchitectReconciles(ctx)
	c.Logger.Info("coordinator ready", "socket", c.api.SocketPath())
	apiErr := c.api.Serve(ctx)
	select {
	case httpsErr := <-httpsResult:
		return errors.Join(apiErr, httpsErr)
	default:
		return apiErr
	}
}

func (c *Coordinator) Recover() error {
	ids, err := c.store.ExecutionIDs()
	if err != nil {
		return err
	}
	processes := ProcessManager{Executable: c.Executable, Store: c.store}
	for _, id := range ids {
		quarantined, err := c.store.Quarantined(id)
		if err != nil {
			return fmt.Errorf("inspect quarantine for %s: %w", id, err)
		}
		if quarantined {
			continue
		}
		_, requestBytes, err := c.store.LoadRequest(id)
		if err != nil {
			if quarantineErr := c.store.Quarantine(id, "immutable request is corrupt", "request.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load request %s: %w", id, err), fmt.Errorf("quarantine request %s: %w", id, quarantineErr))
			}
			continue
		}
		receiptPath := filepath.Join(c.store.ExecutionDir(id), "receipt.json")
		if _, err := os.Stat(receiptPath); err == nil {
			if _, err := c.store.LoadAndValidateReceipt(id, requestBytes); err != nil {
				if quarantineErr := c.store.Quarantine(id, "existing receipt conflicts with immutable execution", "request.json", "receipt.json"); quarantineErr != nil {
					return errors.Join(fmt.Errorf("validate receipt %s: %w", id, err), fmt.Errorf("quarantine receipt %s: %w", id, quarantineErr))
				}
			}
			// A valid receipt is immutable terminal truth.
			continue
		} else if !errors.Is(err, os.ErrNotExist) {
			return fmt.Errorf("stat receipt for %s: %w", id, err)
		}
		state, err := c.store.CurrentState(id)
		if err != nil {
			if quarantineErr := c.store.Quarantine(id, "state event journal is corrupt", "request.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load events %s: %w", id, err), fmt.Errorf("quarantine events %s: %w", id, quarantineErr))
			}
			continue
		}
		if state == domain.StateQuarantined {
			if quarantineErr := c.store.Quarantine(id, "quarantined journal state was missing its reason record", "request.json"); quarantineErr != nil {
				return fmt.Errorf("restore quarantine reason for %s: %w", id, quarantineErr)
			}
			continue
		}
		if state.Terminal() {
			if quarantineErr := c.store.Quarantine(id, "terminal execution is missing its immutable receipt", "request.json"); quarantineErr != nil {
				return fmt.Errorf("quarantine receiptless terminal execution %s: %w", id, quarantineErr)
			}
			continue
		}
		processIdentity, processErr := c.store.LoadProcess(id)
		reason := "nonterminal execution cannot be resumed by Unit 1"
		if processErr == nil {
			owned, err := processes.ExactOwner(processIdentity)
			if err != nil {
				return err
			}
			if owned {
				if err := processes.TerminateOwned(processIdentity); err != nil {
					return err
				}
				reason += "; provably owned child terminated"
			} else {
				reason += "; child ownership unprovable and process was not signaled"
			}
		} else if !errors.Is(processErr, os.ErrNotExist) {
			if quarantineErr := c.store.Quarantine(id, "persisted process identity is corrupt", "request.json", "process.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load process identity %s: %w", id, processErr), fmt.Errorf("quarantine process identity %s: %w", id, quarantineErr))
			}
			continue
		}
		if err := c.store.Quarantine(id, reason, "request.json", "process.json"); err != nil {
			return err
		}
		if err := c.store.ReplaceState(id, domain.StateQuarantined); err != nil {
			return fmt.Errorf("project quarantined state for %s: %w", id, err)
		}
	}
	_, err = c.repairIndex()
	return err
}

func (c *Coordinator) handle(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
	if strings.HasPrefix(request.Method, "ledger.") {
		return c.handleWorkLedger(ctx, request)
	}
	if strings.HasPrefix(request.Method, "console.") {
		return c.handleConsoleView(ctx, request)
	}
	if strings.HasPrefix(request.Method, "project.team.") {
		return c.handleProjectTeam(ctx, request)
	}
	if strings.HasPrefix(request.Method, "project.") {
		return c.handleProject(ctx, request)
	}
	if strings.HasPrefix(request.Method, "terminal.") {
		return c.handleTerminal(ctx, request)
	}
	switch request.Method {
	case "architect.execution.heartbeat":
		return c.handleRecoveryHeartbeat(ctx, request)
	case "architect.checkpoint":
		return c.handleRecoveryCheckpoint(ctx, request)
	case "architect.inspect":
		return c.handleArchitect(ctx, request)
	case "architect.seat":
		return c.handleArchitectSeat(ctx, request)
	case "architect.restart":
		return c.handleArchitectRestart(ctx, request)
	case "architect.message_context.set", "message.session.revoke", "runtime.message_bootstrap.authorize", "runtime.message_bootstrap.wake", "runtime.message_bootstrap.wake-status", "runtime.message_bootstrap.enroll", "runtime.message_bootstrap.revoke", "message.disposition":
		// The Operator's acts moved to the Operator channel (operator_runtime_acts.go).
		return responseError("operator.channel_required", errOperatorChannelRequired)
	case "message.session.status":
		return c.handleMessageSessionStatus(ctx, request)
	case "architect.send":
		return c.handleArchitectSend(ctx, request)
	case "architect.message.post", "architect.message.inbox", "architect.message.ack", "architect.message.answer":
		return c.handleArchitectMessage(ctx, request)
	case "operator.request":
		return c.handleOperator(ctx, request)
	case MessageGatewayMethod:
		return c.handleMessageGateway(ctx, request)
	case "host.track-change":
		var p meetings.GetDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &p); err != nil {
			return responseError("invalid_params", err)
		}
		v, err := c.meetings.GetDocumentChange(p)
		if err != nil {
			return responseError("track_failed", err)
		}
		if err := c.trackOperatorChange(v.Proposal); err != nil {
			return responseError("track_failed", err)
		}
		return ResponseEnvelope{Result: v.Proposal}
	case "status":
		identity := c.servingBuildIdentity()
		return ResponseEnvelope{Result: map[string]any{"ready": true, "readiness_scope": "runtime_api", "provider_restorations_pending": c.pendingRestorations(), "debug": c.Debug, "runtime_release_sha": identity.Revision, "build_identity_available": identity.Available, "build_identity_modified": identity.Modified}}
	case "repair.index":
		rows, err := c.repairIndex()
		if err != nil {
			return responseError("repair_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"executions": len(rows)}}
	case "lifecycle.endpoint.retire_superseded":
		var input struct {
			EndpointID         string `json:"endpoint_id"`
			SuccessorBindingID string `json:"successor_binding_id"`
			AuthorityRef       string `json:"authority_ref"`
		}
		if err := json.Unmarshal(request.Params, &input); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.lifecycle.RetireSupersededEndpoint(ctx, input.EndpointID, input.SuccessorBindingID, input.AuthorityRef, c); err != nil {
			return responseError("endpoint_retirement_failed", err)
		}
		return ResponseEnvelope{Result: map[string]string{"endpoint_id": input.EndpointID, "state": "RETIRED"}}
	case "lifecycle.endpoint.register":
		var endpoint lifecycle.ActorEndpoint
		if err := json.Unmarshal(request.Params, &endpoint); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.admitAndStartLifecycleEndpoint(ctx, endpoint); err != nil {
			return responseError("endpoint_launch_failed", err)
		}
		return ResponseEnvelope{Result: endpoint}
	case "lifecycle.pomar.development.bind":
		return c.handlePomarDevelopmentBinding(ctx, request)
	case "lifecycle.admission.reserve":
		request, err := lifecycle.DecodeProductionReservationRequest(bytes.NewReader(request.Params))
		if err != nil {
			return responseError("invalid_params", err)
		}
		if request.RuntimeRoot != c.RuntimeRoot {
			return responseError("production_reservation_failed", errors.New("lifecycle.production_reservation_runtime_root_mismatch"))
		}
		receipt, err := c.lifecycle.Store.ReserveProductionAdmission(request, c.servingBuildIdentity())
		if err != nil {
			return responseError("production_reservation_failed", err)
		}
		if c.afterReservationCommit != nil {
			c.afterReservationCommit()
		}
		return ResponseEnvelope{Result: receipt}
	case "lifecycle.codex.allocate":
		intent, err := lifecycle.DecodeCodexAllocationIntent(request.Params)
		if err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.allocateCodexSession(ctx, intent)
		if err != nil {
			return responseError("codex_allocation_failed", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.admission.apply":
		plan, err := lifecycle.DecodeProductionAdmissionPlan(bytes.NewReader(request.Params))
		if err != nil {
			return responseError("invalid_params", err)
		}
		endpoints, err := c.applyProductionAdmission(ctx, plan)
		if err != nil {
			return responseError("production_admission_failed", err)
		}
		return ResponseEnvelope{Result: endpoints}
	case "lifecycle.endpoint.list":
		endpoints, err := c.lifecycle.Store.Endpoints()
		if err != nil {
			return responseError("endpoint_list_failed", err)
		}
		return ResponseEnvelope{Result: endpoints}
	case "lifecycle.roster":
		roster, err := c.lifecycle.Roster()
		if err != nil {
			return responseError("roster_failed", err)
		}
		return ResponseEnvelope{Result: roster}
	case "lifecycle.context.observe":
		var params struct {
			EndpointID string `json:"endpoint_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		observation, err := c.lifecycle.ObserveContext(ctx, params.EndpointID)
		if err != nil {
			return responseError("context_observation_failed", err)
		}
		return ResponseEnvelope{Result: observation}
	case "lifecycle.control.retain-result":
		var p struct {
			CommandID string `json:"command_id"`
			Body      string `json:"body"`
		}
		if err := json.Unmarshal(request.Params, &p); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.lifecycle.RetainTranscriptResult(p.CommandID, p.Body)
		if err != nil {
			return responseError("retained_result_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.issue-admitted":
		var command lifecycle.LifecycleCommand
		if err := json.Unmarshal(request.Params, &command); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.issueAdmittedOutcome(command)
		if err != nil {
			return responseError("outcome_admission_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.issue":
		var params struct {
			EndpointID   string                `json:"endpoint_id"`
			Kind         lifecycle.CommandKind `json:"kind"`
			AuthorityRef string                `json:"authority_ref"`
			Instruction  string                `json:"instruction"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		endpoint, err := c.lifecycle.Store.Endpoint(params.EndpointID)
		if err != nil {
			return responseError("endpoint_not_found", err)
		}
		if params.Kind == lifecycle.CommandOutcomeOccurrence {
			return responseError("control_refused", errors.New("outcome requires actor control issue-admitted with an exact-command dispatch lease"))
		}
		command := lifecycle.NewCommand(endpoint, params.Kind, params.AuthorityRef, params.Instruction, time.Now().UTC())
		status, err := c.lifecycle.Issue(command)
		if err != nil {
			return responseError("control_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.status":
		var params struct {
			CommandID string `json:"command_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.lifecycle.Status(params.CommandID)
		if err != nil {
			return responseError("control_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.list":
		statuses, err := c.lifecycle.List()
		if err != nil {
			return responseError("lifecycle_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "lifecycle.rotation.create":
		var plan lifecycle.RotationPlan
		if err := json.Unmarshal(request.Params, &plan); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.rotation.Create(plan)
		if err != nil {
			return responseError("rotation_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.rotation.status":
		var params struct {
			RotationID string `json:"rotation_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.rotation.Status(params.RotationID)
		if err != nil {
			return responseError("rotation_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.rotation.list":
		statuses, err := c.rotation.List()
		if err != nil {
			return responseError("rotation_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "lifecycle.supervision.create":
		var policy lifecycle.SupervisionPolicy
		if err := json.Unmarshal(request.Params, &policy); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.supervision.Create(policy)
		if err != nil {
			return responseError("supervision_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.supervision.status":
		var params struct {
			PolicyID string `json:"policy_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.supervision.Status(params.PolicyID)
		if err != nil {
			return responseError("supervision_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.supervision.list":
		statuses, err := c.supervision.List()
		if err != nil {
			return responseError("supervision_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "operations.status":
		return c.operationsStatus()
	case "delivery.queue.create", "delivery.queue.list", "delivery.queue.retry", "delivery.policy.status":
		return c.handleDeliveryQueue(request)
	case "fleetci.discover", "fleetci.status", "fleetci.probe":
		return c.handleFleetCI(ctx, request)
	case "capacity.policy.create", "capacity.observe", "capacity.status", "capacity.tick":
		return c.handleCapacity(ctx, request)
	case "autonomy.loop.create":
		var loop autonomy.OutcomeLoop
		if err := json.Unmarshal(request.Params, &loop); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.autonomy.Store.PutLoop(loop); err != nil {
			return responseError("autonomy_loop_refused", err)
		}
		return ResponseEnvelope{Result: loop}
	case "autonomy.loop.list":
		loops, err := c.autonomy.Store.Loops()
		if err != nil {
			return responseError("autonomy_list_failed", err)
		}
		return ResponseEnvelope{Result: loops}
	case "autonomy.loop.status":
		var params struct {
			LoopID string `json:"loop_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		loop, err := c.autonomy.Store.Loop(params.LoopID)
		if err != nil {
			return responseError("autonomy_loop_not_found", err)
		}
		occurrences, err := c.autonomy.Store.Occurrences(params.LoopID)
		if err != nil {
			return responseError("autonomy_status_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"loop": loop, "occurrences": occurrences}}
	case "autonomy.tick":
		if err := c.autonomy.Tick(ctx); err != nil {
			return responseError("autonomy_tick_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"reconciled": true}}
	case "autonomy.attention.list":
		items, err := c.autonomy.Store.Attention()
		if err != nil {
			return responseError("attention_list_failed", err)
		}
		capacityItems, err := c.capacityAttention()
		if err != nil {
			return responseError("capacity_attention_failed", err)
		}
		items = append(items, capacityItems...)
		return ResponseEnvelope{Result: items}
	case "capability.lease.create":
		var lease capabilities.Lease
		if err := json.Unmarshal(request.Params, &lease); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.capabilities.Put(lease); err != nil {
			return responseError("capability_lease_refused", err)
		}
		return ResponseEnvelope{Result: lease}
	case "capability.lease.revoke":
		var params struct {
			LeaseID string `json:"lease_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.capabilities.Revoke(params.LeaseID); err != nil {
			return responseError("capability_revoke_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"revoked": true}}
	case "meeting.artifact.admit":
		var params meetings.AdmitTranscriptRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		artifact, err := c.meetings.AdmitTranscript(params)
		if err != nil {
			return responseError("meeting_artifact_refused", err)
		}
		return ResponseEnvelope{Result: artifact}
	case "meeting.snapshot":
		var params meetings.SnapshotRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		snapshot, err := c.meetings.Snapshot(params)
		if err != nil {
			return responseError("meeting_snapshot_failed", err)
		}
		return ResponseEnvelope{Result: snapshot}
	case "meeting.interpretation.admit":
		var params meetings.MeetingInterpretation
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		interpretation, err := c.meetings.AdmitInterpretation(params)
		if err != nil {
			return responseError("meeting_interpretation_refused", err)
		}
		return ResponseEnvelope{Result: interpretation}
	case "meeting.action.decide":
		var params meetings.DecideActionRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		decision, err := c.meetings.Decide(params)
		if err != nil {
			return responseError("meeting_action_decision_refused", err)
		}
		return ResponseEnvelope{Result: decision}
	case "meeting.capability.authorize":
		var params meetings.InvocationAuthorization
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		authorization, err := c.meetings.AuthorizeInvocation(params)
		if err != nil {
			return responseError("meeting_capability_refused", err)
		}
		return ResponseEnvelope{Result: authorization}
	case "meeting.capability.receipt.admit":
		var params meetings.InvocationReceipt
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.meetings.RecordInvocationReceipt(params); err != nil {
			return responseError("meeting_capability_receipt_refused", err)
		}
		return ResponseEnvelope{Result: params}
	case "meeting.capability.reconcile":
		var params meetings.InvocationReconciliation
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.meetings.ReconcileInvocation(params); err != nil {
			return responseError("meeting_capability_reconciliation_refused", err)
		}
		return ResponseEnvelope{Result: params}
	case "meeting.action.release":
		var params meetings.ReleaseActionRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		packet, receipt, err := c.meetings.ReleaseAction(params)
		if err != nil {
			return responseError("meeting_action_release_refused", err)
		}
		return ResponseEnvelope{Result: map[string]any{"packet": packet, "receipt": receipt}}
	case "meeting.document-change.propose":
		var params meetings.ProposeDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		proposal, err := c.meetings.ProposeDocumentChange(params)
		if err != nil {
			return responseError("meeting_document_change_refused", err)
		}
		if err := c.trackOperatorChange(proposal); err != nil {
			return responseError("proposal_stored_plan_pending", err)
		}
		return ResponseEnvelope{Result: proposal}
	case "meeting.document-change.get":
		var params meetings.GetDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		material, err := c.meetings.GetDocumentChange(params)
		if err != nil {
			return responseError("meeting_document_change_not_available", err)
		}
		return ResponseEnvelope{Result: material}
	case "meeting.document-change.authorize":
		var params meetings.ReviewDocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		result, err := c.meetings.AuthorizeDocumentChangeReview(params)
		if err != nil {
			return responseError("meeting_document_change_authorization_refused", err)
		}
		return ResponseEnvelope{Result: result}
	case "meeting.document-change.submit":
		var params delivery.DocumentChangeRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.submitDocumentChange(ctx, params)
		if err != nil {
			return responseError("meeting_document_change_submission_failed", err)
		}
		return ResponseEnvelope{Result: status}
	case "knowledge.source.append":
		var source contextledger.SourceMessage
		if err := json.Unmarshal(request.Params, &source); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.contexts.AddSource(source); err != nil {
			return responseError("context_source_refused", err)
		}
		return ResponseEnvelope{Result: source}
	case "knowledge.summary.admit":
		var summary contextledger.Summary
		if err := json.Unmarshal(request.Params, &summary); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.contexts.AdmitSummary(summary); err != nil {
			return responseError("context_summary_refused", err)
		}
		return ResponseEnvelope{Result: summary}
	case "knowledge.context.manifest":
		var params struct {
			OrganizationID string `json:"organization_id"`
			ProjectID      string `json:"project_id"`
			SessionID      string `json:"session_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		manifest, err := c.contexts.Manifest(params.OrganizationID, params.ProjectID, params.SessionID)
		if err != nil {
			return responseError("context_manifest_failed", err)
		}
		return ResponseEnvelope{Result: manifest}
	case "knowledge.memory.put":
		var item memory.Item
		if err := json.Unmarshal(request.Params, &item); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.memories.Put(item); err != nil {
			return responseError("memory_put_refused", err)
		}
		return ResponseEnvelope{Result: item}
	case "knowledge.memory.search":
		var params struct {
			OrganizationID string `json:"organization_id"`
			ProjectID      string `json:"project_id"`
			AccessScope    string `json:"access_scope"`
			Query          string `json:"query"`
			Limit          int    `json:"limit"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		items, err := c.memories.Items(params.OrganizationID, params.ProjectID, params.AccessScope)
		if err != nil {
			return responseError("memory_load_failed", err)
		}
		index := memory.Index{Items: items}
		result, err := index.Search(ctx, params.OrganizationID, params.ProjectID, params.AccessScope, params.Query, params.Limit)
		if err != nil {
			return responseError("memory_search_failed", err)
		}
		return ResponseEnvelope{Result: result}
	case "debug.seed":
		if !c.Debug {
			return responseError("debug_disabled", errors.New("coordinator was not started with --debug"))
		}
		var params struct {
			State      domain.ExecutionState `json:"state"`
			SpawnChild bool                  `json:"spawn_child"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		id, err := c.seed(params.State, params.SpawnChild)
		if err != nil {
			return responseError("seed_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"execution_id": id}}
	case "debug.execute":
		if !c.Debug {
			return responseError("debug_disabled", errors.New("coordinator was not started with --debug"))
		}
		var params struct {
			Mode fake.Mode `json:"mode"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		id, err := c.execute(ctx, params.Mode)
		if err != nil {
			return responseError("execute_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"execution_id": id}}
	default:
		return responseError("method_not_found", fmt.Errorf("unknown method %q", request.Method))
	}
}

func (c *Coordinator) servingBuildIdentity() buildidentity.Identity {
	source := c.BuildIdentitySource
	if source == nil {
		source = buildidentity.ExecutableSource{}
	}
	return source.Current()
}

func (c *Coordinator) startLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.startLifecycleEndpointMode(ctx, endpoint, false)
}

func (c *Coordinator) startLifecycleEndpointMode(ctx context.Context, endpoint lifecycle.ActorEndpoint, restore bool) error {
	if c.stopping.Load() {
		return errors.New("lifecycle.runtime_stopping")
	}
	if err := ctx.Err(); err != nil {
		return err
	}
	run, err := c.lifecycle.Store.ClaimEndpointRunForStart(endpoint, c.controllerInstanceID)
	if err != nil {
		return err
	}
	return c.startLifecycleEndpointRun(ctx, endpoint, run, restore)
}

// Starts the exact already-claimed incarnation. Recovery must not silently
// acquire a different run between durable reservation and provider launch.
func (c *Coordinator) startLifecycleEndpointRun(ctx context.Context, endpoint lifecycle.ActorEndpoint, run lifecycle.EndpointRunEvent, restore bool) error {
	if err := ctx.Err(); err != nil {
		return err
	}
	if c.stopping.Load() {
		return errors.New("lifecycle.runtime_stopping")
	}
	if run.ControllerInstanceID != c.controllerInstanceID || run.EndpointID != endpoint.EndpointID || run.ControllerID != endpoint.ControllerID || run.ProviderSessionID != endpoint.ProviderSessionID {
		return errors.New("lifecycle.start_custody_mismatch")
	}
	if err := c.lifecycle.Store.VerifyEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation); err != nil {
		return err
	}
	endpoint.ControllerInstanceID = run.ControllerInstanceID
	endpoint.ProcessIncarnation = run.ProcessIncarnation
	var startErr error
	if endpoint.Seat == "pomar" && endpoint.ProjectID == "@organization" {
		startErr = c.pomarDevelopmentDriver().InspectSession(ctx, endpoint)
	} else if c.endpointStarter != nil {
		startErr = c.endpointStarter(ctx, endpoint)
	} else {
		switch endpoint.Provider {
		case lifecycle.ProviderClaude:
			if restore {
				startErr = c.claude.Restore(ctx, endpoint)
			} else {
				startErr = c.claude.Start(ctx, endpoint)
			}
		case lifecycle.ProviderCodex:
			startErr = c.codex.Start(ctx, endpoint)
		default:
			startErr = errors.New("lifecycle provider unsupported")
		}
	}
	if gate, ok := ctx.Value(startupBudgetKey{}).(*startupBudget); ok {
		budgetErr := gate.finish(ctx)
		if startErr == nil {
			startErr = budgetErr
		}
	}
	if startErr == nil {
		startErr = ctx.Err()
	}
	if startErr == nil && c.stopping.Load() {
		startErr = errors.New("lifecycle.runtime_stopping")
	}
	if startErr == nil {
		startErr = c.lifecycle.Store.VerifyEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
	}
	if startErr == nil {
		c.recordLifecycleRunProcess(endpoint, run)
		c.bindArchitectMessageEndpoint(ctx, endpoint)
	}
	if startErr != nil {
		_ = c.lifecycle.Store.EscalateRestoreFailure(endpoint, run)
	}
	if startErr != nil && c.nativeProviderUnowned(endpoint) {
		_ = c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
	}
	return startErr
}

// recordLifecycleRunProcess keeps the launched kernel root beside the run so
// its death stays provable after this daemon. Best effort by design: without
// the record a later observer reads UNBOUND, never a false proof of death.
func (c *Coordinator) recordLifecycleRunProcess(endpoint lifecycle.ActorEndpoint, run lifecycle.EndpointRunEvent) {
	var root processidentity.Identity
	var ok bool
	switch {
	case endpoint.Provider == lifecycle.ProviderClaude && c.claude != nil:
		root, ok = c.claude.KernelRoot(endpoint)
	case endpoint.Provider == lifecycle.ProviderCodex && c.codex != nil:
		root, ok = c.codex.KernelRoot(endpoint)
	}
	if ok {
		_ = c.lifecycle.Store.RecordEndpointRunProcess(run, root)
	}
}

func (c *Coordinator) applyProductionAdmission(ctx context.Context, plan lifecycle.ProductionAdmissionPlan) ([]lifecycle.ActorEndpoint, error) {
	c.admissionMu.Lock()
	defer c.admissionMu.Unlock()
	if c.lifecycle == nil || c.lifecycle.Store == nil || c.lifecycle.Bindings == nil {
		return nil, errors.New("lifecycle.production_admission_unavailable")
	}
	serving := c.servingBuildIdentity()
	if err := serving.Validate(); err != nil {
		return nil, fmt.Errorf("lifecycle.production_admission_serving_build_invalid: %w", err)
	}
	if plan.RuntimeReleaseSHA != serving.Revision {
		return nil, errors.New("lifecycle.production_admission_runtime_release_mismatch")
	}
	if plan.RuntimeRoot != c.RuntimeRoot {
		return nil, errors.New("lifecycle.production_admission_runtime_root_mismatch")
	}
	if plan.UsesClaude() && plan.ClaudePermissionMode != c.ClaudePermissionMode {
		return nil, errors.New("lifecycle.production_admission_claude_permission_mismatch")
	}
	if err := plan.VerifyReservation(); err != nil {
		return nil, err
	}
	if err := plan.VerifyCodexAllocation(); err != nil {
		return nil, err
	}
	endpoints, err := plan.ActorEndpoints(time.Now().UTC())
	if err != nil {
		return nil, err
	}
	recorded, err := c.lifecycle.Store.ProductionAdmissionRecorded(plan)
	if err != nil {
		return nil, err
	}
	storedEndpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return nil, err
	}
	for _, expected := range endpoints {
		if err := c.lifecycle.Bindings.VerifyBinding(expected); err != nil {
			return nil, err
		}
		for _, stored := range storedEndpoints {
			if stored.OrganizationID == expected.OrganizationID && stored.ProjectID == expected.ProjectID && stored.Seat == expected.Seat && stored.State == lifecycle.EndpointActive && stored.EndpointID != expected.EndpointID {
				return nil, errors.New("lifecycle.production_admission_active_endpoint_conflict")
			}
			if stored.EndpointID != expected.EndpointID {
				continue
			}
			if !recorded {
				return nil, errors.New("lifecycle.production_admission_preexisting_endpoint")
			}
			if !sameProductionEndpointIdentity(stored, expected) {
				return nil, lifecycle.ErrIdentityConflict
			}
			if run, runErr := c.lifecycle.Store.LatestEndpointRun(expected.EndpointID); runErr == nil && (run.EndpointID != expected.EndpointID || run.ControllerID != expected.ControllerID || run.ProviderSessionID != expected.ProviderSessionID) {
				return nil, errors.New("lifecycle.production_admission_run_identity_mismatch")
			}
		}
	}
	if err := c.lifecycle.Store.RecordProductionAdmission(plan); err != nil {
		return nil, err
	}
	if err := c.lifecycle.Store.AppendProductionAdmissionEvent(lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: plan.AdmissionID, State: lifecycle.ProductionAdmissionIntentRecorded, OccurredAt: time.Now().UTC()}); err != nil {
		return nil, err
	}
	result := make([]lifecycle.ActorEndpoint, 0, len(endpoints))
	for _, expected := range endpoints {
		stored, storedErr := c.lifecycle.Store.Endpoint(expected.EndpointID)
		if errors.Is(storedErr, os.ErrNotExist) {
			if err := c.admitAndStartProductionLifecycleEndpoint(ctx, expected); err != nil {
				return nil, err
			}
			if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, expected)); err != nil {
				return nil, err
			}
			if c.afterAdmissionStep != nil {
				if err := c.afterAdmissionStep(expected.Seat); err != nil {
					return nil, err
				}
			}
			result = append(result, expected)
			continue
		}
		if storedErr != nil {
			return nil, storedErr
		}
		if run, runErr := c.lifecycle.Store.LatestEndpointRun(stored.EndpointID); runErr == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID && run.ControllerID == stored.ControllerID && run.ProviderSessionID == stored.ProviderSessionID {
			if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, stored)); err != nil {
				return nil, err
			}
			result = append(result, stored)
			continue
		}
		if stored.State != lifecycle.EndpointActive && stored.State != lifecycle.EndpointDisconnected && stored.State != lifecycle.EndpointProvisional {
			return nil, errors.New("lifecycle.production_admission_endpoint_not_restartable")
		}
		if err := c.startLifecycleEndpoint(ctx, stored); err != nil {
			return nil, err
		}
		if err := c.lifecycle.Store.AppendProductionAdmissionEvent(productionAdmissionStartedEvent(plan.AdmissionID, stored)); err != nil {
			return nil, err
		}
		if c.afterAdmissionStep != nil {
			if err := c.afterAdmissionStep(stored.Seat); err != nil {
				return nil, err
			}
		}
		result = append(result, stored)
	}
	for i := range result {
		from := result[i].State
		if from == lifecycle.EndpointProvisional || from == lifecycle.EndpointDisconnected {
			if err := c.lifecycle.Store.TransitionEndpoint(result[i].EndpointID, from, lifecycle.EndpointActive, "reviewed production triad fully started"); err != nil {
				return nil, err
			}
			result[i].State = lifecycle.EndpointActive
		}
	}
	if c.beforeAdmissionTerminal != nil {
		if err := c.beforeAdmissionTerminal(plan.AdmissionID); err != nil {
			return nil, err
		}
	}
	if err := c.lifecycle.Store.AppendProductionAdmissionEvent(lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: plan.AdmissionID, State: lifecycle.ProductionAdmissionTriadActivated, OccurredAt: time.Now().UTC()}); err != nil {
		return nil, err
	}
	return result, nil
}

func productionAdmissionStartedEvent(admissionID string, endpoint lifecycle.ActorEndpoint) lifecycle.ProductionAdmissionEvent {
	return lifecycle.ProductionAdmissionEvent{SchemaVersion: lifecycle.SchemaVersion, AdmissionID: admissionID, State: lifecycle.ProductionAdmissionProviderStarted, Seat: endpoint.Seat, BindingID: endpoint.BindingID, EndpointID: endpoint.EndpointID, ControllerID: endpoint.ControllerID, ProviderSessionID: endpoint.ProviderSessionID, OccurredAt: time.Now().UTC()}
}

func sameProductionEndpointIdentity(stored, expected lifecycle.ActorEndpoint) bool {
	return stored.SchemaVersion == expected.SchemaVersion && stored.AdmissionID == expected.AdmissionID && stored.EndpointID == expected.EndpointID && stored.OrganizationID == expected.OrganizationID && stored.ProjectID == expected.ProjectID && stored.Seat == expected.Seat && stored.BindingID == expected.BindingID && stored.LeaseEpoch == expected.LeaseEpoch && stored.RuntimeID == expected.RuntimeID && stored.BindingRoot == expected.BindingRoot && strings.Join(stored.DeclaredSeats, ",") == strings.Join(expected.DeclaredSeats, ",") && stored.CapsuleID == expected.CapsuleID && stored.CapsuleRef == expected.CapsuleRef && stored.CapsuleSHA256 == expected.CapsuleSHA256 && stored.ExternalSubjectID == expected.ExternalSubjectID && stored.ExternalSubject == expected.ExternalSubject && stored.Provider == expected.Provider && stored.ProviderSessionID == expected.ProviderSessionID && stored.Mode == expected.Mode && stored.ControllerID == expected.ControllerID && stored.Generation == expected.Generation && stored.Worktree == expected.Worktree && stored.Agent == expected.Agent && stored.Model == expected.Model && stored.Capabilities == expected.Capabilities
}

func (c *Coordinator) allocateCodexSession(ctx context.Context, intent lifecycle.CodexAllocationIntent) (lifecycle.CodexAllocationStatus, error) {
	c.allocationMu.Lock()
	defer c.allocationMu.Unlock()
	if c.lifecycle == nil || c.lifecycle.Store == nil || c.codex == nil {
		return lifecycle.CodexAllocationStatus{}, errors.New("lifecycle.codex_allocator_unavailable")
	}
	status, err := c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
	if err == nil {
		if status.Intent != intent {
			return status, lifecycle.ErrIdentityConflict
		}
		if status.Terminal == nil {
			if holdErr := c.lifecycle.Store.HoldCodexAllocation(intent.AllocationID, "prior thread/start outcome is unresolved; blind retry refused", time.Now().UTC()); holdErr != nil {
				return status, holdErr
			}
			return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
		}
		return status, nil
	}
	if !errors.Is(err, os.ErrNotExist) {
		return lifecycle.CodexAllocationStatus{}, err
	}
	if _, err := c.lifecycle.Store.BeginCodexAllocation(intent); err != nil {
		return lifecycle.CodexAllocationStatus{}, err
	}
	providerSessionID, allocationErr := c.codex.Allocate(ctx, intent)
	if allocationErr != nil {
		reason := "provider refused fresh Codex thread allocation before a session id was observed"
		terminal := c.lifecycle.Store.RefuseCodexAllocation
		if lifecycle.IsCodexAllocationAmbiguous(allocationErr) {
			reason = "thread/start outcome is uncertain; blind retry refused and no binding or endpoint may be recorded"
			terminal = c.lifecycle.Store.HoldCodexAllocation
		}
		if err := terminal(intent.AllocationID, reason, time.Now().UTC()); err != nil {
			return lifecycle.CodexAllocationStatus{}, errors.Join(allocationErr, err)
		}
		return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
	}
	if c.afterCodexAllocate != nil {
		if err := c.afterCodexAllocate(intent); err != nil {
			return lifecycle.CodexAllocationStatus{}, err
		}
	}
	if err := c.lifecycle.Store.CompleteCodexAllocation(intent.AllocationID, providerSessionID, time.Now().UTC()); err != nil {
		return lifecycle.CodexAllocationStatus{}, err
	}
	return c.lifecycle.Store.CodexAllocationStatus(intent.AllocationID)
}

func (c *Coordinator) closeLifecycleEndpoint(endpoint lifecycle.ActorEndpoint) error {
	if endpoint.Seat == "pomar" && endpoint.ProjectID == "@organization" {
		return errors.New("lifecycle.pomar_workspace_action_fencing_required")
	}
	run, runErr := c.lifecycle.Store.LatestEndpointRun(endpoint.EndpointID)
	if runErr != nil {
		return runErr
	}
	if run.ControllerInstanceID != c.controllerInstanceID || run.ControllerID != endpoint.ControllerID || run.ProviderSessionID != endpoint.ProviderSessionID {
		return errors.New("lifecycle.stop_custody_mismatch")
	}
	// A caller carrying a captured incarnation must never be retargeted to
	// the current run. Unfenced legacy callers capture once here; the driver
	// validates that exact session while owning its transition slot.
	if (endpoint.ControllerInstanceID != "" || endpoint.ProcessIncarnation != 0) &&
		(endpoint.ControllerInstanceID != run.ControllerInstanceID || endpoint.ProcessIncarnation != run.ProcessIncarnation) {
		return errors.New("lifecycle.stop_custody_mismatch")
	}
	if c.endpointStarter != nil {
		return errors.New("lifecycle.synthetic_stop_proof_unavailable")
	}
	if runErr == nil {
		endpoint.ControllerInstanceID = run.ControllerInstanceID
		endpoint.ProcessIncarnation = run.ProcessIncarnation
	}
	var err error
	switch endpoint.Provider {
	case lifecycle.ProviderClaude:
		err = c.claude.CloseExpected(endpoint)
	case lifecycle.ProviderCodex:
		err = c.codex.CloseExpected(endpoint)
	}
	if err != nil {
		return err
	}
	if runErr == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID {
		return c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
	}
	return nil
}

func (c *Coordinator) Provision(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	if endpoint.State != lifecycle.EndpointProvisional {
		return errors.New("lifecycle successor must be provisional")
	}
	return c.admitAndStartLifecycleEndpoint(ctx, endpoint)
}

func (c *Coordinator) Stop(_ context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.closeLifecycleEndpoint(endpoint)
}

func (c *Coordinator) admitAndStartLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	if c.DevelopmentMessageBootstrap && endpoint.OrganizationID == lifecycle.DevelopmentMessageOrganization {
		if ctx.Value(developmentBootstrapAdmissionKey{}) != true {
			return errOperatorChannelRequired
		}
		b, err := c.developmentBootstrapAuthority()
		if err != nil {
			return err
		}
		if !reflect.DeepEqual(endpoint, b.Endpoint) {
			return lifecycle.ErrDevelopmentBootstrap
		}
	}
	return c.admitAndStartLifecycleEndpointWithRegistration(ctx, endpoint, false)
}

func (c *Coordinator) admitAndStartProductionLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	return c.admitAndStartLifecycleEndpointWithRegistration(ctx, endpoint, true)
}

func (c *Coordinator) admitAndStartLifecycleEndpointWithRegistration(ctx context.Context, endpoint lifecycle.ActorEndpoint, production bool) error {
	prior, priorErr := c.lifecycle.Store.Endpoint(endpoint.EndpointID)
	var registerErr error
	if production {
		registerErr = c.lifecycle.RegisterProductionEndpoint(endpoint)
	} else {
		registerErr = c.lifecycle.RegisterEndpoint(endpoint)
	}
	if registerErr != nil {
		return registerErr
	}
	if err := c.startLifecycleEndpoint(ctx, endpoint); err != nil {
		return err
	}
	if priorErr == nil && prior.State == lifecycle.EndpointDisconnected {
		if err := c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointDisconnected, lifecycle.EndpointActive, "managed provider reconnected"); err != nil {
			_ = c.closeLifecycleEndpoint(endpoint)
			return err
		}
	}
	return nil
}

func (c *Coordinator) restoreLifecycleEndpoints(ctx context.Context) error {
	done, err := c.launchLifecycleRestoration(ctx)
	if err != nil {
		return err
	}
	return <-done
}

func (c *Coordinator) launchLifecycleRestoration(ctx context.Context) (<-chan error, error) {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return nil, err
	}
	// Each endpoint has its own slot. An uncooperative startup retains its slot
	// until it returns; a timeout never licenses a second attempt. The fixed
	// bound caps goroutines without letting the first blocked seat serialize
	// unrelated seats. Larger fleets require explicit admission capacity.
	if len(endpoints) > 256 {
		return nil, errors.New("lifecycle.restore_capacity_exceeded")
	}
	var workers sync.WaitGroup
	failures := make(chan error, len(endpoints))
	for _, endpoint := range endpoints {
		c.restorePending.Store(endpoint.EndpointID, true)
	}
	for _, endpoint := range endpoints {
		workers.Add(1)
		if !c.tasks.start(ctx, "restore/"+endpoint.EndpointID, 0, func(ctx context.Context) {
			defer workers.Done()
			defer c.restorePending.Delete(endpoint.EndpointID)
			timeout := c.ProviderStartupTimeout
			if timeout <= 0 {
				timeout = 30 * time.Second
			}
			startupCtx, gate := startupContext(ctx, timeout)
			c.restorePending.Store(endpoint.EndpointID, gate)
			err := c.restoreLifecycleEndpoint(startupCtx, endpoint)
			_ = gate.finish(startupCtx)
			if err != nil {
				gate.cancel()
			}

			if err != nil {
				failures <- err
			}
		}) {
			workers.Done()
			failures <- errors.New("lifecycle.restore_already_pending_or_stopping")
		}
	}
	done := make(chan error, 1)
	go func() {
		workers.Wait()
		close(failures)
		var errs []error
		for err := range failures {
			errs = append(errs, err)
		}
		done <- errors.Join(errs...)
	}()
	return done, nil
}

func (c *Coordinator) restoreLifecycleEndpoint(ctx context.Context, endpoint lifecycle.ActorEndpoint) error {
	if (endpoint.State != lifecycle.EndpointActive && endpoint.State != lifecycle.EndpointProvisional) || endpoint.OwnershipExpiresAt.Before(time.Now().UTC()) {
		return nil
	}
	if required, requirementErr := c.lifecycle.Store.ProductionAdmissionRequired(endpoint); requirementErr != nil {
		return requirementErr
	} else if required {
		if err := c.lifecycle.Store.VerifyProductionEndpointAdmission(endpoint, true); err != nil {
			if c.Logger != nil {
				c.Logger.Error("production admission endpoint restore refused", "endpoint_id", endpoint.EndpointID, "error", err)
			}
			return nil
		}
	}
	if endpoint.State == lifecycle.EndpointActive {
		if err := c.lifecycle.Bindings.VerifyBinding(endpoint); err != nil {
			c.Logger.Error("lifecycle endpoint binding restore refused", "endpoint_id", endpoint.EndpointID, "error", err)
			_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "binding verification failed before provider restore")
			return nil
		}
	}
	switch endpoint.Provider {
	case lifecycle.ProviderClaude:
		hasConversation, evidenceErr := c.lifecycleEndpointHasInjection(endpoint.EndpointID)
		if evidenceErr != nil {
			return evidenceErr
		}
		var restoreErr error
		if hasConversation {
			restoreErr = c.startLifecycleEndpointMode(ctx, endpoint, true)
		} else {
			// Claude does not persist a --session-id until the first turn.
			// Starting a zero-injection endpoint is safe; attempting --resume
			// would create a decorative process that fails on first control.
			restoreErr = c.startLifecycleEndpoint(ctx, endpoint)
		}
		if restoreErr != nil {
			c.Logger.Error("restore Claude lifecycle endpoint failed", "endpoint_id", endpoint.EndpointID, "error", restoreErr)

			return nil
		}
	case lifecycle.ProviderCodex:
		if err := c.startLifecycleEndpoint(ctx, endpoint); err != nil {
			c.Logger.Error("restore Codex lifecycle endpoint failed", "endpoint_id", endpoint.EndpointID, "error", err)

			return nil
		}
	}
	return nil
}

func (c *Coordinator) lifecycleEndpointHasInjection(endpointID string) (bool, error) {
	commands, err := c.lifecycle.List()
	if err != nil {
		return false, err
	}
	for _, command := range commands {
		if command.Command.EndpointID == endpointID && len(command.Injections) > 0 {
			return true, nil
		}
	}
	return false, nil
}

func (c *Coordinator) runLifecycleSupervisor(ctx context.Context) {
	ticker := time.NewTicker(c.LifecycleTick)
	defer ticker.Stop()
	for {
		select {
		case <-ctx.Done():
			return
		case <-ticker.C:
			c.scheduleSupervisor(ctx)

		}
	}
}

func (c *Coordinator) renewOwnedLifecycleEndpoints(now time.Time) error {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return err
	}
	var failures []error
	for _, endpoint := range endpoints {
		if endpoint.State != lifecycle.EndpointActive || endpoint.OwnershipExpiresAt.Sub(now) > lifecycle.EndpointRenewalLeadTime {
			continue
		}
		request := lifecycle.EndpointOwnershipRenewalRequest{SchemaVersion: lifecycle.SchemaVersion, RenewalID: domain.MustNewID("renewal"), EndpointID: endpoint.EndpointID, ControllerID: endpoint.ControllerID, BindingID: endpoint.BindingID, LeaseEpoch: endpoint.LeaseEpoch, Generation: endpoint.Generation, TTLSeconds: int64(lifecycle.DefaultEndpointOwnershipTTL / time.Second), RequestedAt: now}
		if _, err := c.lifecycle.RenewEndpointOwnership(request); err != nil {
			failures = append(failures, fmt.Errorf("%s: %w", endpoint.EndpointID, err))
		}
	}
	return errors.Join(failures...)
}

type autonomyDispatcher struct {
	lifecycle    *lifecycle.Controller
	capabilities *capabilities.Store
}

func (d autonomyDispatcher) Dispatch(_ context.Context, loop autonomy.OutcomeLoop, occurrence autonomy.Occurrence) (string, error) {
	if !loop.Isolation.ReadyAt(time.Now().UTC()) {
		return "", errors.New("autonomy.isolation_not_enforced")
	}
	endpoint, err := d.lifecycle.Store.Endpoint(loop.ExecutorEndpointID)
	if err != nil {
		return "", err
	}
	if endpoint.OrganizationID != loop.OrganizationID || endpoint.ProjectID != loop.ProjectID {
		return "", errors.New("autonomy.executor_scope_mismatch")
	}
	if err := d.capabilities.Authorize(loop.CapabilityLeaseID, loop.OrganizationID, loop.ProjectID, loop.LoopID, loop.RequiredOperation, loop.RequiredResource); err != nil {
		return "", err
	}
	command := lifecycle.NewCommand(endpoint, lifecycle.CommandOutcomeOccurrence, loop.AuthorityRef, loop.Instruction+"\nOccurrence: "+occurrence.OccurrenceID+"\nIdempotency key: "+occurrence.IdempotencyKey, time.Now().UTC())
	command.CausationRef = occurrence.OccurrenceID
	command.DispatchAdmission = &lifecycle.DispatchAdmission{LeaseID: loop.CapabilityLeaseID, AttemptID: loop.LoopID, Operation: loop.RequiredOperation, Resource: loop.RequiredResource}
	status, err := d.lifecycle.Issue(command)
	if err != nil {
		return "", err
	}
	return status.Command.CommandID, nil
}

func (c *Coordinator) reconcileOutcomeReceipts() {
	loops, err := c.autonomy.Store.Loops()
	if err != nil {
		return
	}
	for _, loop := range loops {
		occurrences, _ := c.autonomy.Store.Occurrences(loop.LoopID)
		for _, occurrence := range occurrences {
			if occurrence.State != autonomy.OccurrenceDispatched || occurrence.CommandID == "" {
				continue
			}
			status, err := c.lifecycle.Status(occurrence.CommandID)
			if err != nil {
				continue
			}
			if status.State == lifecycle.StateCompleted {
				_ = c.autonomy.Complete(occurrence.OccurrenceID, true, "binding-fenced receipt admitted")
			}
			if status.State == lifecycle.StateHeld || status.State == lifecycle.StateRefused || status.State == lifecycle.StateExpired {
				_ = c.autonomy.Complete(occurrence.OccurrenceID, false, string(status.State))
			}
		}
	}
}

func (c *Coordinator) releaseOwnedEndpointRuns() {
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return
	}
	for _, endpoint := range endpoints {
		run, err := c.lifecycle.Store.LatestEndpointRun(endpoint.EndpointID)
		if err == nil && run.State == lifecycle.EndpointRunClaimed && run.ControllerInstanceID == c.controllerInstanceID {
			endpoint.ControllerInstanceID, endpoint.ProcessIncarnation = run.ControllerInstanceID, run.ProcessIncarnation
			if !c.nativeProviderUnowned(endpoint) {
				continue
			}
			_ = c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
		}
	}
}

// Unknown startup/stop outcomes retain the run fence. UNOWNED means only that
// this native driver has relinquished its provider process, not that native
// tool descendants stopped or external effects were reconciled.
func (c *Coordinator) nativeProviderUnowned(endpoint lifecycle.ActorEndpoint) bool {
	if endpoint.Seat == "pomar" && endpoint.ProjectID == "@organization" {
		return false
	}
	if c.endpointStarter != nil {
		return false
	} // injected starters supply no exit proof
	switch endpoint.Provider {
	case lifecycle.ProviderClaude:
		return c.claude != nil && c.claude.Custody(endpoint) == "UNOWNED"
	case lifecycle.ProviderCodex:
		return c.codex != nil && c.codex.Custody(endpoint) == "UNOWNED"
	}
	return false
}

func responseError(code string, err error) ResponseEnvelope {
	return ResponseEnvelope{Error: &ErrorEnvelope{Code: code, Message: err.Error()}}
}

func (c *Coordinator) seed(target domain.ExecutionState, spawn bool) (domain.ExecutionID, error) {
	executionID := domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix))
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    executionID,
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	if _, err := c.store.CreateRequest(request); err != nil {
		return "", err
	}
	path, err := statePath(target)
	if err != nil {
		return "", err
	}
	var previous domain.ExecutionState
	for _, next := range path {
		if previous != "" {
			if err := domain.ValidateTransition(previous, next); err != nil {
				return "", err
			}
		}
		if err := c.store.AppendEvent(domain.ExecutionEvent{SchemaVersion: 1, ExecutionID: executionID, From: previous, To: next, Reason: "debug fault-injection seed"}); err != nil {
			return "", err
		}
		previous = next
	}
	if err := c.store.ReplaceState(executionID, target); err != nil {
		return "", err
	}
	if spawn {
		if target != domain.StateRunning {
			return "", errors.New("synthetic child may only be spawned for RUNNING")
		}
		manager := ProcessManager{Executable: c.Executable, Store: c.store}
		if _, err := manager.StartSynthetic(executionID); err != nil {
			return "", err
		}
	}
	_, err = c.repairIndex()
	return executionID, err
}

func (c *Coordinator) execute(ctx context.Context, mode fake.Mode) (domain.ExecutionID, error) {
	switch mode {
	case fake.Complete, fake.Fail, fake.Block:
	default:
		return "", fmt.Errorf("unsupported fake runtime mode %q", mode)
	}
	executionID := domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix))
	payload, _ := json.Marshal(map[string]any{"runtime": "fake", "mode": mode})
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    executionID,
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
		Payload:        payload,
	}
	requestBytes, err := c.store.CreateRequest(request)
	if err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, "", domain.StateQueued, "debug execution created"); err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, domain.StateQueued, domain.StateAdmitted, "debug execution admitted"); err != nil {
		return "", err
	}
	if err := c.appendTransition(executionID, domain.StateAdmitted, domain.StatePreparing, "fake runtime preparing"); err != nil {
		return "", err
	}
	runtime := c.RuntimeFactory(mode)
	if _, err := runtime.Probe(ctx); err != nil {
		if finishErr := c.finishExecution(executionID, requestBytes, domain.StatePreparing, domain.StateFailed, "runtime probe failed: "+err.Error()); finishErr != nil {
			return "", errors.Join(err, finishErr)
		}
		return executionID, nil
	}
	handle, err := runtime.Start(ctx, providers.TurnRequest{
		ExecutionID: executionID,
		TurnID:      request.TurnID,
		Input:       payload,
	}, func(event providers.Event) error {
		data, err := json.Marshal(event)
		if err != nil {
			return err
		}
		return c.store.AppendRuntimeEvent(executionID, data)
	})
	if err != nil {
		if finishErr := c.finishExecution(executionID, requestBytes, domain.StatePreparing, domain.StateFailed, "runtime start failed: "+err.Error()); finishErr != nil {
			return "", errors.Join(err, finishErr)
		}
		return executionID, nil
	}
	if err := c.appendTransition(executionID, domain.StatePreparing, domain.StateRunning, "fake runtime started"); err != nil {
		return "", err
	}
	go func() {
		result, waitErr := runtime.Wait(ctx, handle)
		if ctx.Err() != nil {
			return
		}
		if waitErr != nil {
			if err := c.finishExecution(executionID, requestBytes, domain.StateRunning, domain.StateFailed, "runtime failed: "+waitErr.Error()); err != nil {
				c.Logger.Error("finish failed debug execution", "execution_id", executionID, "error", err)
			}
			return
		}
		if !result.Completed {
			if err := c.finishExecution(executionID, requestBytes, domain.StateRunning, domain.StateFailed, "runtime ended without completion"); err != nil {
				c.Logger.Error("finish incomplete debug execution", "execution_id", executionID, "error", err)
			}
			return
		}
		if err := c.appendTransition(executionID, domain.StateRunning, domain.StateVerifying, "fake result entered verification"); err != nil {
			c.Logger.Error("verify debug execution", "execution_id", executionID, "error", err)
			return
		}
		if err := c.finishExecution(executionID, requestBytes, domain.StateVerifying, domain.StateSucceeded, "fake runtime completed"); err != nil {
			c.Logger.Error("finish completed debug execution", "execution_id", executionID, "error", err)
		}
	}()
	return executionID, nil
}

func (c *Coordinator) appendTransition(id domain.ExecutionID, from, to domain.ExecutionState, reason string) error {
	if err := c.store.AppendEvent(domain.ExecutionEvent{
		SchemaVersion: 1,
		ExecutionID:   id,
		From:          from,
		To:            to,
		Reason:        reason,
	}); err != nil {
		return err
	}
	return c.store.ReplaceState(id, to)
}

func (c *Coordinator) finishExecution(
	id domain.ExecutionID,
	requestBytes []byte,
	from domain.ExecutionState,
	to domain.ExecutionState,
	reason string,
) error {
	c.projectionMu.Lock()
	defer c.projectionMu.Unlock()
	if err := c.appendTransition(id, from, to, reason); err != nil {
		return err
	}
	receipt := domain.ExecutionReceipt{
		SchemaVersion: 1,
		ReceiptID:     domain.ReceiptID(domain.MustNewID(domain.ReceiptPrefix)),
		ExecutionID:   id,
		RequestDigest: domain.Digest(requestBytes),
		State:         to,
		CompletedAt:   time.Now().UTC(),
		Reason:        reason,
	}
	if _, err := c.store.CreateReceipt(receipt, requestBytes); err != nil {
		return err
	}
	_, err := c.store.RepairIndex()
	return err
}

func (c *Coordinator) repairIndex() ([]store.IndexRow, error) {
	c.projectionMu.Lock()
	defer c.projectionMu.Unlock()
	return c.store.RepairIndex()
}

func statePath(target domain.ExecutionState) ([]domain.ExecutionState, error) {
	base := []domain.ExecutionState{domain.StateQueued}
	switch target {
	case domain.StateQueued:
		return base, nil
	case domain.StateAdmitted:
		return append(base, domain.StateAdmitted), nil
	case domain.StatePreparing:
		return append(base, domain.StateAdmitted, domain.StatePreparing), nil
	case domain.StateRunning:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning), nil
	case domain.StateWaitingApproval:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateWaitingApproval), nil
	case domain.StateVerifying:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateVerifying), nil
	case domain.StateCancelling:
		return append(base, domain.StateAdmitted, domain.StatePreparing, domain.StateRunning, domain.StateCancelling), nil
	default:
		return nil, fmt.Errorf("debug seed does not support state %s", target)
	}
}

func (c *Coordinator) pendingRestorations() int {
	count := 0
	c.restorePending.Range(func(_, _ any) bool { count++; return true })
	return count
}
