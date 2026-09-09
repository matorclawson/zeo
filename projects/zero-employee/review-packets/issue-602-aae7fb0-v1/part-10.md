## Self-contained implementation packet — Part 10/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### S044 — `contracts/contracts_test.go` — lines 251–452, segment 2/2

Full-file SHA-256: `b3e7d47892fa4ee9912edba661adbb9daf270bc5da929e8abde0433759ff770c`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
	}
	compiler := jsonschema.NewCompiler()
	compiler.AssertFormat()
	if err := compiler.AddResource(schemaPath, schemaDocument); err != nil {
		t.Fatalf("add schema %s: %v", schemaPath, err)
	}
	schema, err := compiler.Compile(schemaPath)
	if err != nil {
		t.Fatalf("compile schema %s: %v", schemaPath, err)
	}
	fixtureData, err := os.ReadFile(filepath.Join("fixtures", fixturePath))
	if err != nil {
		t.Fatal(err)
	}
	var fixture map[string]any
	if err := json.Unmarshal(fixtureData, &fixture); err != nil {
		t.Fatal(err)
	}
	mutate(fixture)
	if err := schema.Validate(fixture); err == nil {
		t.Fatalf("mutated %s unexpectedly validated against %s", fixturePath, schemaPath)
	}
}

func TestGoJSONFieldsMatchSchemaProperties(t *testing.T) {
	assertSchemaFields(t, "execution-request.schema.json", domain.ExecutionRequest{}, true)
	assertSchemaFields(t, "execution-receipt.schema.json", domain.ExecutionReceipt{}, true)
	assertSchemaFields(t, "capability-probe.schema.json", providers.Capabilities{}, true)
	assertSchemaFields(t, "unix-api-envelope.schema.json", service.RequestEnvelope{}, false)
	assertSchemaFields(t, "migrate_inspect.schema.json", migrate.Snapshot{}, false)
	assertSchemaFields(t, "migrate_apply_result.schema.json", migrate.ApplyResult{}, true)
	assertSchemaFields(t, "migrate_rollback_result.schema.json", migrate.RollbackResult{}, true)
	assertSchemaFields(t, "migrate_generation_manifest.schema.json", migrate.GenerationManifest{}, true)
	assertSchemaFields(t, "migrate_generation_receipt.schema.json", migrate.ApplyReceipt{}, true)
	assertSchemaFields(t, "migrate_governance_index.schema.json", migrate.GovernanceIndex{}, true)
	assertSchemaFields(t, "migrate_authority_bundle.schema.json", migrate.AuthorityBundle{}, true)
	assertSchemaFields(t, "governance_receipt.schema.json", governance.Receipt{}, true)
	assertSchemaFields(t, "governance_session.schema.json", governance.Session{}, true)
	assertSchemaFields(t, "governance_policy.schema.json", governance.Policy{}, true)
	assertSchemaFields(t, "governance_merge_settings_evidence.schema.json", governance.MergeSettingsEvidence{}, true)
	assertSchemaFields(t, "governance_prepare_merge_record.schema.json", governance.PrepareMergeRecord{}, true)
	assertSchemaFields(t, "governance_review_evidence.schema.json", governance.ReviewEvidence{}, true)
	assertSchemaFields(t, "governance_post_merge_evidence.schema.json", governance.PostMergeEvidence{}, true)
	assertSchemaFields(t, "governance_post_merge_record.schema.json", governance.PostMergeRecord{}, true)
	assertSchemaFields(t, "governance_authorization.schema.json", governance.Authorization{}, true)
	assertSchemaFields(t, "organization_project.schema.json", organization.Project{}, true)
	assertSchemaFields(t, "organization_binding_event.schema.json", organization.BindingEvent{}, false)
	assertSchemaFields(t, "organization_binding_receipt.schema.json", organization.Receipt{}, true)
	assertSchemaFields(t, "organization_cutover_receipt.schema.json", organization.CutoverReceipt{}, true)
	assertSchemaFields(t, "organization_work_packet.schema.json", organization.WorkPacket{}, true)
	assertSchemaFields(t, "organization_delivery_session.schema.json", organization.DeliverySession{}, false)
	assertSchemaFields(t, "organization_attempt.schema.json", organization.Attempt{}, false)
	assertSchemaFields(t, "organization_occupancy_event.schema.json", organization.OccupancyEvent{}, false)
	assertSchemaFields(t, "terminal_observation.schema.json", terminal.Observation{}, true)
	assertSchemaFields(t, "terminal_adoption_plan.schema.json", terminal.AdoptionPlan{}, true)
	if service.APIVersion != 1 {
		t.Fatalf("Go APIVersion=%d drifted from schemas", service.APIVersion)
	}
}

func TestGovernanceNestedGoJSONFieldsMatchSchemaDefinitions(t *testing.T) {
	assertSchemaDefinitionFields(t, "governance_receipt.schema.json", "diagnostic", governance.Diagnostic{})
	assertSchemaDefinitionFields(t, "governance_session.schema.json", "identity", governance.ReviewIdentity{})
	assertSchemaDefinitionFields(t, "governance_authorization.schema.json", "git", governance.GitState{})
	assertSchemaDefinitionFields(t, "governance_authorization.schema.json", "merge_settings", governance.MergeSettingsEvidence{})
	assertSchemaDefinitionFields(t, "governance_post_merge_record.schema.json", "evidence", governance.PostMergeEvidence{})
	assertSchemaDefinitionFields(t, "governance_post_merge_record.schema.json", "receipt", governance.Receipt{})
}

func TestMigrateNestedGoJSONFieldsMatchSchemaDefinitions(t *testing.T) {
	for name, model := range map[string]any{
		"readiness":            migrate.Readiness{},
		"corpus":               migrate.CorpusIdentity{},
		"git":                  migrate.GitFacts{},
		"git_governance":       migrate.GitGovernanceFacts{},
		"counts":               migrate.Counts{},
		"document":             migrate.Document{},
		"identity":             migrate.Identity{},
		"status":               migrate.StatusFacts{},
		"relations":            migrate.Relations{},
		"governance":           migrate.GovernanceFields{},
		"presence_string":      migrate.StringValue{},
		"presence_any":         migrate.AnyValue{},
		"document_git":         migrate.DocumentGitFacts{},
		"seat":                 migrate.SeatIdentity{},
		"session":              migrate.SessionIdentity{},
		"collision":            migrate.Collision{},
		"tombstone":            migrate.Tombstone{},
		"reference_validation": migrate.ReferenceCheck{},
		"unknown_artifact":     migrate.UnknownArtifact{},
		"excluded_local_state": migrate.ExcludedLocalState{},
		"diagnostic":           migrate.Diagnostic{},
	} {
		assertSchemaDefinitionFields(t, "migrate_inspect.schema.json", name, model)
	}
}

func TestTerminalNestedGoJSONFieldsMatchSchemaDefinitions(t *testing.T) {
	assertSchemaDefinitionFields(t, "terminal_observation.schema.json", "server", terminal.ServerIdentity{})
	assertSchemaDefinitionFields(t, "terminal_observation.schema.json", "session", terminal.SessionObservation{})
	assertSchemaDefinitionFields(t, "terminal_observation.schema.json", "pane", terminal.PaneObservation{})
	assertSchemaDefinitionFields(t, "terminal_adoption_plan.schema.json", "server", terminal.ServerIdentity{})
	assertSchemaDefinitionFields(t, "terminal_adoption_plan.schema.json", "pane_reference", terminal.PaneReference{})
	assertSchemaDefinitionFields(t, "terminal_adoption_plan.schema.json", "entry", terminal.AdoptionPlanEntry{})
}

func assertSchemaDefinitionFields(t *testing.T, schemaPath string, definitionName string, model any) {
	t.Helper()
	data, err := os.ReadFile(schemaPath)
	if err != nil {
		t.Fatal(err)
	}
	var schema struct {
		Definitions map[string]struct {
			Properties map[string]json.RawMessage `json:"properties"`
			Required   []string                   `json:"required"`
		} `json:"$defs"`
	}
	if err := json.Unmarshal(data, &schema); err != nil {
		t.Fatal(err)
	}
	definition, ok := schema.Definitions[definitionName]
	if !ok {
		t.Fatalf("%s lacks $defs.%s", schemaPath, definitionName)
	}
	assertJSONFieldsMatchProperties(t, schemaPath+"#/$defs/"+definitionName, model, definition.Properties, definition.Required)
}

func assertSchemaFields(t *testing.T, schemaPath string, model any, exact bool) {
	t.Helper()
	data, err := os.ReadFile(schemaPath)
	if err != nil {
		t.Fatal(err)
	}
	var schema struct {
		Properties map[string]json.RawMessage `json:"properties"`
		Required   []string                   `json:"required"`
	}
	if err := json.Unmarshal(data, &schema); err != nil {
		t.Fatal(err)
	}
	if exact {
		assertJSONFieldsMatchProperties(t, schemaPath, model, schema.Properties, schema.Required)
		return
	}
	modelType := reflect.TypeOf(model)
	for index := 0; index < modelType.NumField(); index++ {
		tag := modelType.Field(index).Tag.Get("json")
		name := bytes.Split([]byte(tag), []byte(","))[0]
		if len(name) == 0 || string(name) == "-" {
			continue
		}
		if _, ok := schema.Properties[string(name)]; !ok {
			t.Errorf("%s lacks property for Go field %s", schemaPath, name)
		}
	}
}

func assertJSONFieldsMatchProperties(t *testing.T, label string, model any, properties map[string]json.RawMessage, requiredNames []string) {
	t.Helper()
	modelType := reflect.TypeOf(model)
	goFields := make(map[string]bool)
	for index := 0; index < modelType.NumField(); index++ {
		tag := modelType.Field(index).Tag.Get("json")
		name := bytes.Split([]byte(tag), []byte(","))[0]
		if len(name) == 0 || string(name) == "-" {
			continue
		}
		if _, ok := properties[string(name)]; !ok {
			t.Errorf("%s lacks property for Go field %s", label, name)
		}
		goFields[string(name)] = !strings.Contains(tag, ",omitempty")
	}
	for property := range properties {
		if _, ok := goFields[property]; !ok {
			t.Errorf("%s property %s has no Go field", label, property)
		}
	}
	required := make(map[string]bool, len(requiredNames))
	for _, name := range requiredNames {
		required[name] = true
		if _, ok := goFields[name]; !ok {
			t.Errorf("%s requires %s without a Go field", label, name)
		}
	}
	for name, goRequired := range goFields {
		if goRequired && !required[name] {
			t.Errorf("%s does not require non-optional Go field %s", label, name)
		}
	}
}

func decodeFixture(t *testing.T, name string, target any) {
	t.Helper()
	data, err := os.ReadFile(filepath.Join("fixtures", name))
	if err != nil {
		t.Fatal(err)
	}
	if err := json.Unmarshal(data, target); err != nil {
		t.Fatalf("%s: %v", name, err)
	}
}
```

### S045 — `contracts/fixtures/terminal-adoption-plan-v2.json` — lines 1–74, segment 1/1

Full-file SHA-256: `fa18f885cdf5263bb58eccc25329d22d6d58681028caaea27e816eee84c1266c`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```json
{
  "schema": "zeo.terminal-adoption-plan/v2",
  "plan_id": "adoptionplan_90f89dca578860351266b8c9be311644243134cd09f27b9679350b16f182776e",
  "observation_id": "observation_46792c3a96556e12ba601c50deae9bc6ea7140c2a6b9bb2e07d845d4ce2c2048",
  "source": {
    "socket": "/private/tmp/tmux-501/default",
    "pid": 37351,
    "server_started_at": "2026-05-28T20:26:40Z"
  },
  "planned_at": "2026-09-07T10:01:00Z",
  "maximum_age_seconds": 300,
  "expected_sessions": ["zeoruntime"],
  "process_disposition": "PRESERVE",
  "entries": [
    {
      "session_name": "zeoruntime",
      "seat_tag": "master",
      "seat_tag_authority": "OBSERVED_METADATA",
      "disposition": "CREATE_REQUIRED",
      "reason": "expected tagged pane is absent",
      "panes": [],
      "lifecycle_state": "OBSERVED_UNMANAGED",
      "identity_assurance": "TMUX_PANE_PID_AND_OS_START_SECONDS",
      "credential_state": "UNKNOWN",
      "control_state": "UNKNOWN"
    },
    {
      "session_name": "zeoruntime",
      "seat_tag": "principal",
      "seat_tag_authority": "OBSERVED_METADATA",
      "disposition": "ADOPT",
      "reason": "live inherited pane identity is observable; preserve without control",
      "panes": [
        {
          "session_id": "$9",
          "window_id": "@9",
          "window_name": "team",
          "pane_id": "%33",
          "pane_pid": 26991,
          "pane_process_started_at": "2026-09-07T09:00:00Z",
          "pane_tty": "/dev/ttys037"
        }
      ],
      "lifecycle_state": "OBSERVED_UNMANAGED",
      "identity_assurance": "TMUX_PANE_PID_AND_OS_START_SECONDS",
      "credential_state": "UNKNOWN",
      "control_state": "UNKNOWN"
    },
    {
      "session_name": "zeoruntime",
      "seat_tag": "sparring",
      "seat_tag_authority": "OBSERVED_METADATA",
      "disposition": "CREATE_REQUIRED",
      "reason": "expected tagged pane is absent",
      "panes": [],
      "lifecycle_state": "OBSERVED_UNMANAGED",
      "identity_assurance": "TMUX_PANE_PID_AND_OS_START_SECONDS",
      "credential_state": "UNKNOWN",
      "control_state": "UNKNOWN"
    },
    {
      "session_name": "zeoruntime",
      "seat_tag": "steward",
      "seat_tag_authority": "OBSERVED_METADATA",
      "disposition": "CREATE_REQUIRED",
      "reason": "expected tagged pane is absent",
      "panes": [],
      "lifecycle_state": "OBSERVED_UNMANAGED",
      "identity_assurance": "TMUX_PANE_PID_AND_OS_START_SECONDS",
      "credential_state": "UNKNOWN",
      "control_state": "UNKNOWN"
    }
  ]
}
```

### S046 — `contracts/fixtures/terminal-observation-v2.json` — lines 1–33, segment 1/1

Full-file SHA-256: `3a2c6ccf03c2486b53d1fbfb702755993a7d95a7f2b33a6371d937fde5e5da24`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```json
{
  "schema": "zeo.terminal-observation/v2",
  "observation_id": "observation_46792c3a96556e12ba601c50deae9bc6ea7140c2a6b9bb2e07d845d4ce2c2048",
  "observing_runtime_release_sha": "8fb65ba8b7750fe7b1114e7cdbc3ffdcce2f95ef",
  "observed_at": "2026-09-07T10:00:00Z",
  "source": {
    "socket": "/private/tmp/tmux-501/default",
    "pid": 37351,
    "server_started_at": "2026-05-28T20:26:40Z"
  },
  "sessions": [
    {
      "session_id": "$9",
      "session_name": "zeoruntime"
    }
  ],
  "panes": [
    {
      "session_id": "$9",
      "session_name": "zeoruntime",
      "window_id": "@9",
      "window_name": "team",
      "pane_id": "%33",
      "seat_tag": "principal",
      "dead": false,
      "pane_pid": 26991,
      "pane_process_started_at": "2026-09-07T09:00:00Z",
      "pane_tty": "/dev/ttys037",
      "current_command": "codex",
      "current_path": "/workspace/org"
    }
  ]
}
```

### S047 — `contracts/terminal_adoption_plan.schema.json` — lines 1–62, segment 1/1

Full-file SHA-256: `fee8db1f17d2439dd97b8f3b713e27ecda822f696cdd8b471685cd4686468085`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zeroemployee.org/contracts/terminal_adoption_plan.schema.json",
  "title": "TerminalAdoptionPlan",
  "type": "object",
  "required": ["schema", "plan_id", "observation_id", "source", "planned_at", "maximum_age_seconds", "expected_sessions", "process_disposition", "entries"],
  "properties": {
    "schema": { "const": "zeo.terminal-adoption-plan/v2" },
    "plan_id": { "type": "string", "pattern": "^adoptionplan_[0-9a-f]{64}$" },
    "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
    "source": { "$ref": "#/$defs/server" },
    "planned_at": { "type": "string", "format": "date-time" },
    "maximum_age_seconds": { "type": "integer", "minimum": 1 },
    "expected_sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "type": "string", "minLength": 1 } },
    "process_disposition": { "const": "PRESERVE" },
    "entries": { "type": "array", "minItems": 1, "items": { "$ref": "#/$defs/entry" } }
  },
  "$defs": {
    "server": {
      "type": "object",
      "required": ["socket", "pid", "server_started_at"],
      "properties": {
        "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
        "pid": { "type": "integer", "minimum": 1 },
        "server_started_at": { "type": "string", "format": "date-time" }
      },
      "additionalProperties": false
    },
    "pane_reference": {
      "type": "object",
      "required": ["session_id", "window_id", "window_name", "pane_id", "pane_pid", "pane_process_started_at", "pane_tty"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
        "window_name": { "type": "string" },
        "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
        "pane_pid": { "type": "integer", "minimum": 1 },
        "pane_process_started_at": { "type": "string", "format": "date-time" },
        "pane_tty": { "type": "string", "minLength": 1 }
      },
      "additionalProperties": false
    },
    "entry": {
      "type": "object",
      "required": ["session_name", "seat_tag", "seat_tag_authority", "disposition", "reason", "panes", "lifecycle_state", "identity_assurance", "credential_state", "control_state"],
      "properties": {
        "session_name": { "type": "string", "minLength": 1 },
        "seat_tag": { "type": "string" },
        "seat_tag_authority": { "const": "OBSERVED_METADATA" },
        "disposition": { "enum": ["ADOPT", "CREATE_REQUIRED", "CONFLICT", "UNVERIFIABLE"] },
        "reason": { "type": "string", "minLength": 1 },
        "panes": { "type": "array", "items": { "$ref": "#/$defs/pane_reference" } },
        "lifecycle_state": { "const": "OBSERVED_UNMANAGED" },
        "identity_assurance": { "const": "TMUX_PANE_PID_AND_OS_START_SECONDS" },
        "credential_state": { "const": "UNKNOWN" },
        "control_state": { "const": "UNKNOWN" }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

### S048 — `contracts/terminal_adoption_plan_v1.schema.json` — lines 1–62, segment 1/1

Full-file SHA-256: `82ff0eb03fbebb9519c5f194246f025f6b95a01cb0bccd77ad40d15aff8bcb50`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zeroemployee.org/contracts/terminal_adoption_plan_v1.schema.json",
  "title": "TerminalAdoptionPlan",
  "type": "object",
  "required": ["schema", "plan_id", "observation_id", "source", "planned_at", "maximum_age_seconds", "expected_sessions", "process_disposition", "entries"],
  "properties": {
    "schema": { "const": "zeo.terminal-adoption-plan/v1" },
    "plan_id": { "type": "string", "pattern": "^adoptionplan_[0-9a-f]{64}$" },
    "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
    "source": { "$ref": "#/$defs/server" },
    "planned_at": { "type": "string", "format": "date-time" },
    "maximum_age_seconds": { "type": "integer", "minimum": 1 },
    "expected_sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "type": "string", "minLength": 1 } },
    "process_disposition": { "const": "PRESERVE" },
    "entries": { "type": "array", "minItems": 1, "items": { "$ref": "#/$defs/entry" } }
  },
  "$defs": {
    "server": {
      "type": "object",
      "required": ["socket", "pid", "server_started_at"],
      "properties": {
        "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
        "pid": { "type": "integer", "minimum": 1 },
        "server_started_at": { "type": "string", "format": "date-time" }
      },
      "additionalProperties": false
    },
    "pane_reference": {
      "type": "object",
      "required": ["session_id", "window_id", "window_name", "pane_id", "pane_pid", "pane_created_at", "pane_tty"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
        "window_name": { "type": "string" },
        "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
        "pane_pid": { "type": "integer", "minimum": 1 },
        "pane_created_at": { "type": "string", "format": "date-time" },
        "pane_tty": { "type": "string", "minLength": 1 }
      },
      "additionalProperties": false
    },
    "entry": {
      "type": "object",
      "required": ["session_name", "seat_tag", "seat_tag_authority", "disposition", "reason", "panes", "lifecycle_state", "identity_assurance", "credential_state", "control_state"],
      "properties": {
        "session_name": { "type": "string", "minLength": 1 },
        "seat_tag": { "type": "string" },
        "seat_tag_authority": { "const": "OBSERVED_METADATA" },
        "disposition": { "enum": ["ADOPT", "CREATE_REQUIRED", "CONFLICT", "UNVERIFIABLE"] },
        "reason": { "type": "string", "minLength": 1 },
        "panes": { "type": "array", "items": { "$ref": "#/$defs/pane_reference" } },
        "lifecycle_state": { "const": "OBSERVED_UNMANAGED" },
        "identity_assurance": { "const": "TMUX_PANE_PID_AND_START" },
        "credential_state": { "const": "UNKNOWN" },
        "control_state": { "const": "UNKNOWN" }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

### S049 — `contracts/terminal_observation.schema.json` — lines 1–57, segment 1/1

Full-file SHA-256: `1f5612f8f709a7f5b8ba5bd5cf9e88ec74b5da1276b589a1d87568d8ce414a68`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zeroemployee.org/contracts/terminal_observation.schema.json",
  "title": "TerminalObservation",
  "type": "object",
  "required": ["schema", "observation_id", "observing_runtime_release_sha", "observed_at", "source", "sessions", "panes"],
  "properties": {
    "schema": { "const": "zeo.terminal-observation/v2" },
    "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
    "observing_runtime_release_sha": { "type": "string", "pattern": "^[0-9a-f]{40}$" },
    "observed_at": { "type": "string", "format": "date-time" },
    "source": { "$ref": "#/$defs/server" },
    "sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/session" } },
    "panes": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/pane" } }
  },
  "$defs": {
    "server": {
      "type": "object",
      "required": ["socket", "pid", "server_started_at"],
      "properties": {
        "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
        "pid": { "type": "integer", "minimum": 1 },
        "server_started_at": { "type": "string", "format": "date-time" }
      },
      "additionalProperties": false
    },
    "session": {
      "type": "object",
      "required": ["session_id", "session_name"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "session_name": { "type": "string", "minLength": 1 }
      },
      "additionalProperties": false
    },
    "pane": {
      "type": "object",
      "required": ["session_id", "session_name", "window_id", "window_name", "pane_id", "seat_tag", "dead", "pane_pid", "pane_process_started_at", "pane_tty", "current_command", "current_path"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "session_name": { "type": "string", "minLength": 1 },
        "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
        "window_name": { "type": "string" },
        "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
        "seat_tag": { "type": "string" },
        "dead": { "type": "boolean" },
        "pane_pid": { "type": "integer", "minimum": 1 },
        "pane_process_started_at": { "type": "string", "format": "date-time" },
        "pane_tty": { "type": "string", "minLength": 1 },
        "current_command": { "type": "string", "minLength": 1 },
        "current_path": { "type": "string", "pattern": "^/", "minLength": 1 }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

### S050 — `contracts/terminal_observation_v1.schema.json` — lines 1–57, segment 1/1

Full-file SHA-256: `374643f883c2b278f85bc39fa36e6ae429ec13d9bf2db10978d4459eeaa6180d`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://zeroemployee.org/contracts/terminal_observation_v1.schema.json",
  "title": "TerminalObservation",
  "type": "object",
  "required": ["schema", "observation_id", "observing_runtime_release_sha", "observed_at", "source", "sessions", "panes"],
  "properties": {
    "schema": { "const": "zeo.terminal-observation/v1" },
    "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
    "observing_runtime_release_sha": { "type": "string", "pattern": "^[0-9a-f]{40}$" },
    "observed_at": { "type": "string", "format": "date-time" },
    "source": { "$ref": "#/$defs/server" },
    "sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/session" } },
    "panes": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/pane" } }
  },
  "$defs": {
    "server": {
      "type": "object",
      "required": ["socket", "pid", "server_started_at"],
      "properties": {
        "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
        "pid": { "type": "integer", "minimum": 1 },
        "server_started_at": { "type": "string", "format": "date-time" }
      },
      "additionalProperties": false
    },
    "session": {
      "type": "object",
      "required": ["session_id", "session_name"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "session_name": { "type": "string", "minLength": 1 }
      },
      "additionalProperties": false
    },
    "pane": {
      "type": "object",
      "required": ["session_id", "session_name", "window_id", "window_name", "pane_id", "seat_tag", "dead", "pane_pid", "pane_created_at", "pane_tty", "current_command", "current_path"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
        "session_name": { "type": "string", "minLength": 1 },
        "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
        "window_name": { "type": "string" },
        "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
        "seat_tag": { "type": "string" },
        "dead": { "type": "boolean" },
        "pane_pid": { "type": "integer", "minimum": 1 },
        "pane_created_at": { "type": "string", "format": "date-time" },
        "pane_tty": { "type": "string", "minLength": 1 },
        "current_command": { "type": "string", "minLength": 1 },
        "current_path": { "type": "string", "pattern": "^/", "minLength": 1 }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

### S051 — `.github/workflows/ci.yml` — lines 1–62, segment 1/1

Full-file SHA-256: `a7da76040c0a76fe31b7a5edb6bc1a96940fc6829a282c687746b0b291ef1b1a`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```yaml
name: CI

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]
    types: [opened, synchronize, reopened, ready_for_review]

concurrency:
  group: ci-${{ github.event.pull_request.number || github.run_id }}
  cancel-in-progress: ${{ github.event_name == 'pull_request' }}

jobs:
  python:
    if: ${{ github.event_name != 'pull_request' || github.event.pull_request.draft == false }}
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: astral-sh/setup-uv@v5
        with:
          enable-cache: true
      - name: Sync
        run: uv sync --group dev

      - name: Monorepo project registry
        run: make verify-projects

      - name: Python verification and distribution coexistence
        run: make verify-python

  go:
    if: ${{ github.event_name != 'pull_request' || github.event.pull_request.draft == false }}
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: actions/setup-go@v5
        with:
          go-version: "1.27.0"
          cache: true
      - name: Go verification and portable crash recovery
        run: make verify-go

  macos-unit1:
    if: ${{ github.event_name != 'pull_request' || github.event.pull_request.draft == false }}
    runs-on: macos-14
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: actions/setup-go@v5
        with:
          go-version: "1.27.0"
          cache: true
      - name: Require Apple Silicon
        run: test "$(uname -m)" = "arm64"
      - name: Real launchd Unit 1 gate
        run: make go-unit1-gate-macos
```

### S052 — `.release/seat-profile-verification.md` — lines 1–8, segment 1/1

Full-file SHA-256: `4ceede0f27bf6b34af36ae85f1c3b31a19cec8f59024987d036f4ec693248cc4`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Verify explicit host credential profiles

kind: minor

Add terminal profile-check with pinned host files, bounded authentication evidence,
fresh process-local identity settings and explicit workspace verification. Refuse
unsafe filesystem paths, identity drift and local Git authentication overrides;
do not infer HTTPS permission, actor activation or organizational authority.
```

### S053 — `.release/terminal-action-identity.md` — lines 1–11, segment 1/1

Full-file SHA-256: `e91bbc8e0eb596b2fb4a47a4e0cd42b14b8692e22eaf00b305d03e9d5a34bf9e`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Recheck console identity at the Git action boundary

kind: minor

Install per-console Git and GitHub CLI entry points that rebuild the pinned
credential environment, require a descendant of the activated provider, and
recheck workspace, branch, remote-routing and profile identity before execution.
Network operations refresh API and SSH authentication before final revalidation.
Console spec v2 adds a remote-routing digest; v1 specs require explicit replanning.
This cooperative command boundary does not grant effect authority or sandbox
same-user processes. Unsupported identity overrides and signing policies refuse.
```

### S054 — `.release/terminal-activation-journal.md` — lines 1–7, segment 1/1

Full-file SHA-256: `b2431b830f476bd1c31a73c254f4a38cf92558a40bc19f8abdf2ee1388fb886c`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Journal single-use terminal launcher activation

kind: no-user-change

Add kernel process/Unix-peer identity and an append-only, process-fenced activation
journal with exclusive target/workspace reservations and single-use nonce redemption.
These internal components do not yet launch providers or grant actor authority.
```

### S055 — `.release/terminal-commit-option-clusters.md` — lines 1–7, segment 1/1

Full-file SHA-256: `bbad47f067ccea7974248a095ad594ad8a82f128dfdd0419e2498ba14000fc8d`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Refuse compact commit author overrides

kind: patch

Reject attached and clustered Git commit options that can reuse another commit's
author, including -CHEAD, -cHEAD and -aCHEAD. The console command guard accepts only
known message/file short-option forms and standalone supported flags.
```

### S056 — `.release/terminal-console-canary-readiness.md` — lines 1–8, segment 1/1

Full-file SHA-256: `468b71a7cc3d12c6215f4430c0363f78801ff7736fec05c7699cb88bb6e37967`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Distinguish process observation from console readiness in the live canary

kind: no-user-change

Wait for the disposable provider's explicit startup acknowledgement and tmux's
session-changed event before exercising client detach. Inspect joined scrollback
for terminal assertions instead of assuming the initial screen remains visible.
Runtime process status still reports observed execution, not provider readiness.
```

### S057 — `.release/terminal-inspection-cli.md` — lines 1–7, segment 1/1

Full-file SHA-256: `c5911d70c97d369b4cb6806cc16081cea5142984eda402a3ac8e1eb824c50faa`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Inspect inherited tmux seats from the runtime CLI

kind: minor

Expose terminal inspect, plan and status using explicit socket selection and
executable provenance. Plans persist only terminal evidence; current status
refuses changed panes and never grants actor or credential authority.
```

### S058 — `.release/terminal-operator-console.md` — lines 1–10, segment 1/1

Full-file SHA-256: `5919d7c77bec628d0433882dc193bdc3d65d90c4a510f2b44e2e68cf7ea7b862`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Launch explicitly configured operator consoles

kind: minor

Wire private pinned console specifications to the runtime coordinator. Launches
reserve targets and workspaces before creating a new tmux session, authenticate
the launcher using kernel peer identity, deliver a single-use challenge outside
tmux metadata, and record provider process evidence separately from activation.
Status reconciles an already activated provider after coordinator interruption;
no terminal operation admits an actor or automatically retries an ambiguous spawn.
```

### S059 — `.release/terminal-os-process-start.md` — lines 1–9, segment 1/1

Full-file SHA-256: `d5204e2636a04e9b371becb6ef5b7fddcce8adda850899e9d582e4f6c9372085`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Use actual OS process start evidence for tmux inventory

kind: breaking

Replace the nonexistent tmux pane_created format with OS process-start observations
and bracket collection to reject server, topology or process drift. Terminal
observation and adoption-plan v2 explicitly name pane_process_started_at and
second-precision OS evidence. Historical v1 schemas and fixtures are preserved;
old records require a fresh v2 observation instead of inferred migration.
```

