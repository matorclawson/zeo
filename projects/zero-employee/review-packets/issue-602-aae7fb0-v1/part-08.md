## Self-contained implementation packet — Part 08/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### S037 — `internal/service/coordinator.go` — lines 501–750, segment 3/6

Full-file SHA-256: `439640fe32a5170a59c9c06daeb2667baf94c5c808ba423a0982e40394dee7b3`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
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
	run, err := c.lifecycle.Store.ClaimEndpointRun(endpoint, c.controllerInstanceID)
	if err != nil {
		return err
	}
	endpoint.ControllerInstanceID = run.ControllerInstanceID
	endpoint.ProcessIncarnation = run.ProcessIncarnation
	var startErr error
	if c.endpointStarter != nil {
		startErr = c.endpointStarter(ctx, endpoint)
	} else {
		switch endpoint.Provider {
		case lifecycle.ProviderClaude:
			startErr = c.claude.Start(ctx, endpoint)
		case lifecycle.ProviderCodex:
			startErr = c.codex.Start(ctx, endpoint)
		default:
			startErr = errors.New("lifecycle provider unsupported")
		}
	}
	if startErr != nil {
		_ = c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
	}
	return startErr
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
	if plan.ClaudePermissionMode != c.ClaudePermissionMode {
		return nil, errors.New("lifecycle.production_admission_claude_permission_mismatch")
	}
	if err := plan.VerifyReservation(); err != nil {
		return nil, err
	}
	if err := plan.VerifyCodexAllocation(); err != nil {
```

### S037 — `internal/service/coordinator.go` — lines 751–1000, segment 4/6

Full-file SHA-256: `439640fe32a5170a59c9c06daeb2667baf94c5c808ba423a0982e40394dee7b3`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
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
	return stored.SchemaVersion == expected.SchemaVersion && stored.AdmissionID == expected.AdmissionID && stored.EndpointID == expected.EndpointID && stored.OrganizationID == expected.OrganizationID && stored.ProjectID == expected.ProjectID && stored.Seat == expected.Seat && stored.BindingID == expected.BindingID && stored.LeaseEpoch == expected.LeaseEpoch && stored.RuntimeID == expected.RuntimeID && stored.BindingRoot == expected.BindingRoot && strings.Join(stored.DeclaredSeats, ",") == strings.Join(expected.DeclaredSeats, ",") && stored.CapsuleID == expected.CapsuleID && stored.CapsuleRef == expected.CapsuleRef && stored.CapsuleSHA256 == expected.CapsuleSHA256 && stored.ExternalSubjectID == expected.ExternalSubjectID && stored.ExternalSubject == expected.ExternalSubject && stored.Provider == expected.Provider && stored.ProviderSessionID == expected.ProviderSessionID && stored.Mode == expected.Mode && stored.ControllerID == expected.ControllerID && stored.Generation == expected.Generation && stored.Worktree == expected.Worktree && stored.Agent == expected.Agent && stored.Capabilities == expected.Capabilities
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
	run, runErr := c.lifecycle.Store.LatestEndpointRun(endpoint.EndpointID)
	if runErr == nil {
		endpoint.ControllerInstanceID = run.ControllerInstanceID
		endpoint.ProcessIncarnation = run.ProcessIncarnation
	}
	var err error
	switch endpoint.Provider {
	case lifecycle.ProviderClaude:
		err = c.claude.Close(endpoint.EndpointID)
	case lifecycle.ProviderCodex:
		err = c.codex.Close(endpoint.EndpointID)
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
		if endpoint.State == lifecycle.EndpointActive {
			_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "managed provider failed to start")
		} else {
			_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider failed to start")
		}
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
	endpoints, err := c.lifecycle.Store.Endpoints()
	if err != nil {
		return err
	}
	for _, endpoint := range endpoints {
		if (endpoint.State != lifecycle.EndpointActive && endpoint.State != lifecycle.EndpointProvisional) || endpoint.OwnershipExpiresAt.Before(time.Now().UTC()) {
			continue
		}
		if required, requirementErr := c.lifecycle.Store.ProductionAdmissionRequired(endpoint); requirementErr != nil {
			return requirementErr
		} else if required {
			if err := c.lifecycle.Store.VerifyProductionEndpointAdmission(endpoint, true); err != nil {
				if c.Logger != nil {
					c.Logger.Error("production admission endpoint restore refused", "endpoint_id", endpoint.EndpointID, "error", err)
				}
				continue
			}
```

### S037 — `internal/service/coordinator.go` — lines 1001–1250, segment 5/6

Full-file SHA-256: `439640fe32a5170a59c9c06daeb2667baf94c5c808ba423a0982e40394dee7b3`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
		}
		if endpoint.State == lifecycle.EndpointActive {
			if err := c.lifecycle.Bindings.VerifyBinding(endpoint); err != nil {
				c.Logger.Error("lifecycle endpoint binding restore refused", "endpoint_id", endpoint.EndpointID, "error", err)
				_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "binding verification failed before provider restore")
				continue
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
				restoreErr = c.claude.Restore(ctx, endpoint)
			} else {
				// Claude does not persist a --session-id until the first turn.
				// Starting a zero-injection endpoint is safe; attempting --resume
				// would create a decorative process that fails on first control.
				restoreErr = c.claude.Start(ctx, endpoint)
			}
			if restoreErr != nil {
				c.Logger.Error("restore Claude lifecycle endpoint failed", "endpoint_id", endpoint.EndpointID, "error", restoreErr)
				if endpoint.State == lifecycle.EndpointActive {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "provider restore failed")
				} else {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider restore failed")
				}
				continue
			}
		case lifecycle.ProviderCodex:
			if err := c.codex.Start(ctx, endpoint); err != nil {
				c.Logger.Error("restore Codex lifecycle endpoint failed", "endpoint_id", endpoint.EndpointID, "error", err)
				if endpoint.State == lifecycle.EndpointActive {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointActive, lifecycle.EndpointDisconnected, "provider restore failed")
				} else {
					_ = c.lifecycle.Store.TransitionEndpoint(endpoint.EndpointID, lifecycle.EndpointProvisional, lifecycle.EndpointRetired, "provisional provider restore failed")
				}
				continue
			}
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
			if err := c.renewOwnedLifecycleEndpoints(time.Now().UTC()); err != nil && c.Logger != nil {
				c.Logger.Error("endpoint ownership renewal failed", "error", err)
			}
			if err := c.lifecycle.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("lifecycle reconciliation failed", "error", err)
			}
			if err := c.rotation.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("rotation reconciliation failed", "error", err)
			}
			if err := c.supervision.Tick(ctx); err != nil && c.Logger != nil {
				c.Logger.Error("standing supervision reconciliation failed", "error", err)
			}
			loops, loopErr := c.autonomy.Store.Loops()
			if loopErr != nil && c.Logger != nil {
				c.Logger.Error("outcome-loop census failed", "error", loopErr)
			}
			for _, loop := range loops {
				if loop.Enabled {
					_ = c.autonomyQueue.Add(loop.LoopID)
				}
			}
			c.reconcileOutcomeReceipts()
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
	if err := d.capabilities.Authorize(loop.CapabilityLeaseID, loop.OrganizationID, loop.ProjectID, loop.LoopID, loop.RequiredOperation, loop.RequiredResource); err != nil {
		return "", err
	}
	endpoint, err := d.lifecycle.Store.Endpoint(loop.ExecutorEndpointID)
	if err != nil {
		return "", err
	}
	command := lifecycle.NewCommand(endpoint, lifecycle.CommandOutcomeOccurrence, loop.AuthorityRef, loop.Instruction+"\nOccurrence: "+occurrence.OccurrenceID+"\nIdempotency key: "+occurrence.IdempotencyKey, time.Now().UTC())
	command.CausationRef = occurrence.OccurrenceID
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
			_ = c.lifecycle.Store.ReleaseEndpointRun(endpoint.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation)
		}
	}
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
```

### S037 — `internal/service/coordinator.go` — lines 1251–1377, segment 6/6

Full-file SHA-256: `439640fe32a5170a59c9c06daeb2667baf94c5c808ba423a0982e40394dee7b3`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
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
```

### S038 — `internal/service/fence.go` — lines 1–89, segment 1/1

Full-file SHA-256: `12cd2530b5cc4216cf22a63aad479e17568fed17dc08db9089516cf6059c7837`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package service

import (
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"time"

	"golang.org/x/sys/unix"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
)

var ErrCoordinatorOwned = errors.New("runtime root already has a coordinator owner")

type Fence struct {
	file    *os.File
	path    string
	leaseID domain.LeaseID
}

type leaseRecord struct {
	SchemaVersion int            `json:"schema_version"`
	LeaseID       domain.LeaseID `json:"lease_id"`
	PID           int            `json:"pid"`
	AcquiredAt    time.Time      `json:"acquired_at"`
}

func AcquireFence(runtimeRoot string) (*Fence, error) {
	dir := filepath.Join(runtimeRoot, "service")
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return nil, err
	}
	path := filepath.Join(dir, "coordinator.lock")
	file, err := os.OpenFile(path, os.O_CREATE|os.O_RDWR, 0o600)
	if err != nil {
		return nil, err
	}
	if err := unix.Flock(int(file.Fd()), unix.LOCK_EX|unix.LOCK_NB); err != nil {
		file.Close()
		if errors.Is(err, unix.EWOULDBLOCK) {
			return nil, ErrCoordinatorOwned
		}
		return nil, err
	}
	record := leaseRecord{
		SchemaVersion: 1,
		LeaseID:       domain.LeaseID(domain.MustNewID(domain.LeasePrefix)),
		PID:           os.Getpid(),
		AcquiredAt:    time.Now().UTC(),
	}
	data, _ := json.MarshalIndent(record, "", "  ")
	if err := file.Truncate(0); err != nil {
		file.Close()
		return nil, err
	}
	if _, err := file.Seek(0, 0); err != nil {
		file.Close()
		return nil, err
	}
	if _, err := file.Write(append(data, '\n')); err != nil {
		file.Close()
		return nil, err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return nil, fmt.Errorf("sync coordinator lease: %w", err)
	}
	return &Fence{file: file, path: path, leaseID: record.LeaseID}, nil
}

func (f *Fence) IncarnationID() string {
	if f == nil {
		return ""
	}
	return string(f.leaseID)
}

func (f *Fence) Close() error {
	if f == nil || f.file == nil {
		return nil
	}
	if err := unix.Flock(int(f.file.Fd()), unix.LOCK_UN); err != nil {
		return err
	}
	return f.file.Close()
}
```

### S039 — `internal/service/peer_darwin.go` — lines 1–32, segment 1/1

Full-file SHA-256: `f678a403e69826f6951451a0a97f9c4a55eec7c7d9912a016736b1dc64c33cde`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
//go:build darwin

package service

import (
	"fmt"
	"net"
	"os"

	"golang.org/x/sys/unix"
)

func verifyPeerOwner(conn *net.UnixConn) error {
	raw, err := conn.SyscallConn()
	if err != nil {
		return err
	}
	var credential *unix.Xucred
	var socketErr error
	if err := raw.Control(func(fd uintptr) {
		credential, socketErr = unix.GetsockoptXucred(int(fd), unix.SOL_LOCAL, unix.LOCAL_PEERCRED)
	}); err != nil {
		return err
	}
	if socketErr != nil {
		return socketErr
	}
	if credential.Uid != uint32(os.Geteuid()) {
		return fmt.Errorf("peer uid %d does not match coordinator uid", credential.Uid)
	}
	return nil
}
```

### S040 — `internal/service/peer_linux.go` — lines 1–32, segment 1/1

Full-file SHA-256: `24798ead67ff0693ead0838bb9be94e59205e5210cff5fac5b275dab15a6a618`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
//go:build linux

package service

import (
	"fmt"
	"net"
	"os"

	"golang.org/x/sys/unix"
)

func verifyPeerOwner(conn *net.UnixConn) error {
	raw, err := conn.SyscallConn()
	if err != nil {
		return err
	}
	var credential *unix.Ucred
	var socketErr error
	if err := raw.Control(func(fd uintptr) {
		credential, socketErr = unix.GetsockoptUcred(int(fd), unix.SOL_SOCKET, unix.SO_PEERCRED)
	}); err != nil {
		return err
	}
	if socketErr != nil {
		return socketErr
	}
	if credential.Uid != uint32(os.Geteuid()) {
		return fmt.Errorf("peer uid %d does not match coordinator uid", credential.Uid)
	}
	return nil
}
```

### S041 — `internal/service/peer_other.go` — lines 1–9, segment 1/1

Full-file SHA-256: `2d0955f45e2777ee67b2441f60fce56a42c538553b264baabd416d0c94f74ded`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
//go:build !darwin && !linux

package service

import "net"

func verifyPeerOwner(*net.UnixConn) error {
	return nil
}
```

