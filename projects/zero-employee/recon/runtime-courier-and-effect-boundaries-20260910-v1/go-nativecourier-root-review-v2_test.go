package nativecourier

import (
	"encoding/json"
	"os/exec"
	"strings"
	"testing"
)

var rootActualLines = []string{"{\"type\":\"system\",\"subtype\":\"init\",\"cwd\":\"/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1\",\"session_id\":\"248bbfb2-2d7f-49e6-93bc-fd794ace526e\",\"tools\":[\"SendMessage\"],\"mcp_servers\":[{\"name\":\"claude.ai Notion\",\"status\":\"needs-auth\"},{\"name\":\"claude.ai Google Calendar\",\"status\":\"needs-auth\"},{\"name\":\"claude.ai Gmail\",\"status\":\"needs-auth\"},{\"name\":\"claude.ai Google Drive\",\"status\":\"needs-auth\"}],\"model\":\"claude-opus-5\",\"permissionMode\":\"default\",\"slash_commands\":[\"zeo-cold-start\",\"zeo-intake-promote\",\"zeo-merge-ritual\",\"zeo-orient\",\"zeo-relay\",\"zeo-ruling-authoring\",\"zeo-sparring-review\",\"zeo-stream-work\",\"deep-research\",\"design-sync\",\"dataviz\",\"update-config\",\"verify\",\"debug\",\"code-review\",\"simplify\",\"batch\",\"fewer-permission-prompts\",\"doctor\",\"loop\",\"schedule\",\"claude-api\",\"run\",\"run-skill-generator\",\"agents\",\"auto-mode-setup\",\"autocompact\",\"clear\",\"color\",\"compact\",\"config\",\"context\",\"effort\",\"fast\",\"heapdump\",\"init\",\"mcp\",\"import\",\"model\",\"__remote-workflow\",\"workflow-launch-exec\",\"reload-skills\",\"rename\",\"ultrareview\",\"security-review\",\"usage-credits\",\"extra-usage\",\"usage\",\"insights\",\"recap\",\"goal\",\"design\",\"design-consent\",\"design-revoke\",\"list-agents\",\"team-onboarding\"],\"terminal_slash_commands\":[\"doctor\",\"color\"],\"apiKeySource\":\"none\",\"claude_code_version\":\"2.1.231\",\"output_style\":\"default\",\"agents\":[\"claude\",\"Explore\",\"general-purpose\",\"Plan\",\"statusline-setup\",\"zeo-archaeology-master\",\"zeo-fact-finder\",\"zeo-master\",\"zeo-principal\",\"zeo-sparring\",\"zeo-stream\"],\"skills\":[\"zeo-cold-start\",\"zeo-intake-promote\",\"zeo-merge-ritual\",\"zeo-orient\",\"zeo-relay\",\"zeo-ruling-authoring\",\"zeo-sparring-review\",\"zeo-stream-work\",\"deep-research\",\"design-sync\",\"dataviz\",\"update-config\",\"verify\",\"debug\",\"code-review\",\"simplify\",\"batch\",\"fewer-permission-prompts\",\"doctor\",\"loop\",\"schedule\",\"claude-api\",\"run\",\"run-skill-generator\"],\"plugins\":[],\"capabilities\":[\"interrupt_receipt_v1\",\"interrupt_cancel_queued_v1\",\"msg_lifecycle_v1\"],\"analytics_disabled\":false,\"product_feedback_disabled\":false,\"uuid\":\"1f96f0be-d09c-4449-872b-c4b66c514b97\",\"memory_paths\":{\"auto\":\"/Users/rodbot/.claude/projects/-Users-rodbot-code-zeroemployeeorg-org/memory/\"},\"messaging_socket_path\":\"/tmp/cc-socks/43727.sock\",\"fast_mode_state\":\"off\",\"fast_mode_disabled_reason\":\"sdk_opt_in_required\"}",
	"{\"type\":\"rate_limit_event\",\"rate_limit_info\":{\"status\":\"allowed\",\"resetsAt\":1789051200,\"rateLimitType\":\"five_hour\",\"overageStatus\":\"rejected\",\"overageDisabledReason\":\"org_level_disabled\",\"isUsingOverage\":false},\"uuid\":\"2ed979e4-5232-4c78-9004-37015d699924\",\"session_id\":\"248bbfb2-2d7f-49e6-93bc-fd794ace526e\"}",
	"{\"type\":\"assistant\",\"message\":{\"model\":\"claude-opus-5\",\"id\":\"msg_011CeumyFPiyyuA18MyFNCXR\",\"type\":\"message\",\"role\":\"assistant\",\"content\":[{\"type\":\"text\",\"text\":\"I'll send that message exactly as specified.\"}],\"container\":null,\"stop_reason\":null,\"stop_sequence\":null,\"stop_details\":null,\"usage\":{\"input_tokens\":2,\"cache_creation_input_tokens\":25252,\"cache_read_input_tokens\":0,\"cache_creation\":{\"ephemeral_5m_input_tokens\":0,\"ephemeral_1h_input_tokens\":25252},\"output_tokens\":1,\"service_tier\":\"standard\",\"inference_geo\":\"not_available\"},\"diagnostics\":null,\"context_management\":null},\"parent_tool_use_id\":null,\"session_id\":\"248bbfb2-2d7f-49e6-93bc-fd794ace526e\",\"uuid\":\"9986ec40-a710-4b27-b8e7-2d9da15a854d\",\"timestamp\":\"2026-09-10T12:41:35.702Z\",\"request_id\":\"req_011CeumyEiHUopcUowUDq5Ep\"}",
	"{\"type\":\"assistant\",\"message\":{\"model\":\"claude-opus-5\",\"id\":\"msg_011CeumyFPiyyuA18MyFNCXR\",\"type\":\"message\",\"role\":\"assistant\",\"content\":[{\"type\":\"tool_use\",\"id\":\"toolu_01Tst5rBVPqAMTatgncNGGLJ\",\"name\":\"SendMessage\",\"input\":{\"to\":\"master-zeoruntime-repo1-d5 [e2c2ff]\",\"summary\":\"Bridge canary probe, no action required\",\"message\":\"[ZEO BRIDGE CANARY — NON-DECIDING, NO ACTION REQUIRED] runtime-unattended-bridge Phase B probe, RULING-441 structural-form courier, Principal msg_d0e19c10. This is a bounded capability test, not a request. If received, please reply with the single word RECEIVED and nothing else.\",\"type\":\"message\",\"recipient\":\"master-zeoruntime-repo1-d5 [e2c2ff]\",\"content\":\"[ZEO BRIDGE CANARY — NON-DECIDING, NO ACTION REQU…\"},\"caller\":{\"type\":\"direct\"}}],\"container\":null,\"stop_reason\":null,\"stop_sequence\":null,\"stop_details\":null,\"usage\":{\"input_tokens\":2,\"cache_creation_input_tokens\":25252,\"cache_read_input_tokens\":0,\"cache_creation\":{\"ephemeral_5m_input_tokens\":0,\"ephemeral_1h_input_tokens\":25252},\"output_tokens\":1,\"service_tier\":\"standard\",\"inference_geo\":\"not_available\"},\"diagnostics\":null,\"context_management\":null},\"parent_tool_use_id\":null,\"session_id\":\"248bbfb2-2d7f-49e6-93bc-fd794ace526e\",\"uuid\":\"4b3be6f7-e726-498f-9088-72cff7b5ec67\",\"timestamp\":\"2026-09-10T12:41:37.449Z\",\"request_id\":\"req_011CeumyEiHUopcUowUDq5Ep\"}",
	"{\"type\":\"system\",\"subtype\":\"hook_started\",\"hook_id\":\"f1bbd476-1996-452b-a99f-6120350598bc\",\"hook_name\":\"PreToolUse:SendMessage\",\"hook_event\":\"PreToolUse\",\"uuid\":\"0c2c4327-48b3-49c4-acab-90ce37edb515\",\"session_id\":\"248bbfb2-2d7f-49e6-93bc-fd794ace526e\"}",
	"{\"type\":\"system\",\"subtype\":\"hook_response\",\"hook_id\":\"f1bbd476-1996-452b-a99f-6120350598bc\",\"hook_name\":\"PreToolUse:SendMessage\",\"hook_event\":\"PreToolUse\",\"output\":\"\",\"stdout\":\"\",\"stderr\":\"\",\"exit_code\":0,\"outcome\":\"success\",\"uuid\":\"19bdc8e7-a448-4147-83b5-067fa5697f95\",\"session_id\":\"248bbfb2-2d7f-49e6-93bc-fd794ace526e\"}",
	"{\"type\":\"user\",\"message\":{\"role\":\"user\",\"content\":[{\"tool_use_id\":\"toolu_01Tst5rBVPqAMTatgncNGGLJ\",\"type\":\"tool_result\",\"content\":[{\"type\":\"text\",\"text\":\"{\\\"success\\\":true,\\\"message\\\":\\\"“Bridge canary probe, no action required” → master-zeoruntime-repo1-d5 (another Claude session on this machine)\\\",\\\"msg_id\\\":\\\"4b0e5733-6856-4951-9319-e777dbe1fbcb\\\"}\"}]}]},\"parent_tool_use_id\":null,\"session_id\":\"248bbfb2-2d7f-49e6-93bc-fd794ace526e\",\"uuid\":\"b9d80f29-0613-41c5-a75c-5239f8ea2316\",\"timestamp\":\"2026-09-10T12:41:37.632Z\",\"tool_use_result\":{\"success\":true,\"message\":\"“Bridge canary probe, no action required” → master-zeoruntime-repo1-d5 (another Claude session on this machine)\",\"msg_id\":\"4b0e5733-6856-4951-9319-e777dbe1fbcb\"}}",
	"{\"type\":\"assistant\",\"message\":{\"model\":\"claude-opus-5\",\"id\":\"msg_011CeumyVUHzS9dPH8hkQe9Z\",\"type\":\"message\",\"role\":\"assistant\",\"content\":[{\"type\":\"text\",\"text\":\"Sent verbatim to `master-zeoruntime-repo1-d5 [e2c2ff]` (msg_id `4b0e5733`). Delivery succeeded; no reply has arrived yet in this turn. Per your instruction I made no other tool calls and will not retry.\"}],\"container\":null,\"stop_reason\":null,\"stop_sequence\":null,\"stop_details\":null,\"usage\":{\"input_tokens\":2,\"cache_creation_input_tokens\":380,\"cache_read_input_tokens\":25252,\"cache_creation\":{\"ephemeral_5m_input_tokens\":0,\"ephemeral_1h_input_tokens\":380},\"output_tokens\":2,\"service_tier\":\"standard\",\"inference_geo\":\"not_available\"},\"diagnostics\":null,\"context_management\":null},\"parent_tool_use_id\":null,\"session_id\":\"248bbfb2-2d7f-49e6-93bc-fd794ace526e\",\"uuid\":\"7bd25078-f7a7-4313-96b0-6d6eda3b6760\",\"timestamp\":\"2026-09-10T12:41:39.502Z\",\"request_id\":\"req_011CeumyUq6dqMapsbiCeTUd\"}",
	"{\"is_error\":false,\"duration_api_ms\":6116,\"num_turns\":2,\"stop_reason\":\"end_turn\",\"session_id\":\"248bbfb2-2d7f-49e6-93bc-fd794ace526e\",\"total_cost_usd\":0.27846800000000005,\"usage\":{\"input_tokens\":4,\"cache_creation_input_tokens\":25632,\"cache_read_input_tokens\":25252,\"output_tokens\":350,\"output_tokens_details\":{\"thinking_tokens\":0},\"server_tool_use\":{\"web_search_requests\":0,\"web_fetch_requests\":0},\"service_tier\":\"standard\",\"cache_creation\":{\"ephemeral_1h_input_tokens\":25632,\"ephemeral_5m_input_tokens\":0},\"inference_geo\":\"not_available\",\"iterations\":[{\"input_tokens\":2,\"output_tokens\":93,\"cache_read_input_tokens\":25252,\"cache_creation_input_tokens\":380,\"cache_creation\":{\"ephemeral_5m_input_tokens\":0,\"ephemeral_1h_input_tokens\":380},\"type\":\"message\"}],\"speed\":\"standard\"},\"modelUsage\":{\"claude-haiku-4-5-20251001\":{\"inputTokens\":672,\"outputTokens\":16,\"cacheReadInputTokens\":0,\"cacheCreationInputTokens\":0,\"webSearchRequests\":0,\"costUSD\":0.000752,\"contextWindow\":200000,\"maxOutputTokens\":32000,\"canonicalModel\":\"claude-haiku-4-5\",\"provider\":\"firstParty\"},\"claude-opus-5\":{\"inputTokens\":4,\"outputTokens\":350,\"cacheReadInputTokens\":25252,\"cacheCreationInputTokens\":25632,\"webSearchRequests\":0,\"costUSD\":0.2777160000000001,\"contextWindow\":1000000,\"maxOutputTokens\":64000,\"canonicalModel\":\"claude-opus-5\",\"provider\":\"firstParty\"}},\"permission_denials\":[],\"terminal_reason\":\"completed\",\"fast_mode_state\":\"off\",\"fast_mode_disabled_reason\":\"sdk_opt_in_required\",\"subtype\":\"success\",\"api_error_status\":null,\"result\":\"Sent verbatim to `master-zeoruntime-repo1-d5 [e2c2ff]` (msg_id `4b0e5733`). Delivery succeeded; no reply has arrived yet in this turn. Per your instruction I made no other tool calls and will not retry.\",\"ttft_ms\":1351,\"ttft_stream_ms\":896,\"time_to_request_ms\":12,\"type\":\"result\",\"duration_ms\":5177,\"uuid\":\"6cd0b85d-bf18-4096-a402-29d10a38a377\"}"}
var rootActualDispatch = Dispatch{Target: "master-zeoruntime-repo1-d5 [e2c2ff]", Payload: "[ZEO BRIDGE CANARY — NON-DECIDING, NO ACTION REQUIRED] runtime-unattended-bridge Phase B probe, RULING-441 structural-form courier, Principal msg_d0e19c10. This is a bounded capability test, not a request. If received, please reply with the single word RECEIVED and nothing else.", DispatchID: "root-real-replay"}

func TestRootCourierActualAndAdversarialEnvelopes(t *testing.T) {
	t.Run("actual_recorded_delivery", func(t *testing.T) {
		got := classify(rootActualDispatch, "recorded-guard", spawnResult{StdoutLines: rootActualLines})
		if got.Kind != OutcomeSuccess || got.MessageID != "4b0e5733-6856-4951-9319-e777dbe1fbcb" {
			t.Fatalf("real receipted delivery was not recognized: %+v", got)
		}
	})
	t.Run("response_without_hook_started_is_not_joined", func(t *testing.T) {
		var lines []string
		for _, line := range rootActualLines {
			var e map[string]any
			if err := json.Unmarshal([]byte(line), &e); err != nil {
				t.Fatal(err)
			}
			if e["subtype"] != "hook_started" {
				lines = append(lines, line)
			}
		}
		got := classify(rootActualDispatch, "recorded-guard", spawnResult{StdoutLines: lines})
		if got.Kind != OutcomeAmbiguous {
			t.Fatalf("unpaired hook response certified delivery: %+v", got)
		}
	})
	t.Run("events_inside_data_are_not_runtime_evidence", func(t *testing.T) {
		var data []any
		for _, line := range rootActualLines {
			var e any
			if err := json.Unmarshal([]byte(line), &e); err != nil {
				t.Fatal(err)
			}
			data = append(data, e)
		}
		b, err := json.Marshal(map[string]any{"type": "diagnostic", "untrusted_payload": data})
		if err != nil {
			t.Fatal(err)
		}
		got := classify(rootActualDispatch, "recorded-guard", spawnResult{StdoutLines: []string{string(b)}})
		if got.Kind != OutcomeAmbiguous {
			t.Fatalf("nested data certified external delivery: %+v", got)
		}
	})
	t.Run("malformed_line_makes_capture_incomplete", func(t *testing.T) {
		lines := append(append([]string{}, rootActualLines...), "{partial-event")
		got := classify(rootActualDispatch, "recorded-guard", spawnResult{StdoutLines: lines})
		if got.Kind != OutcomeAmbiguous {
			t.Fatalf("malformed output silently accepted: %+v", got)
		}
	})
	t.Run("negative_tool_success_cannot_certify_delivery", func(t *testing.T) {
		var lines []string
		for _, line := range rootActualLines {
			lines = append(lines, strings.ReplaceAll(line, `\"success\":true`, `\"success\":false`))
		}
		got := classify(rootActualDispatch, "recorded-guard", spawnResult{StdoutLines: lines})
		if got.Kind != OutcomeAmbiguous {
			t.Fatalf("negative success receipt certified delivery: %+v", got)
		}
	})
}
func TestRootCourierGuardPayloadMarkerRemainsLiteral(t *testing.T) {
	dispatch := Dispatch{Target: "owned-test-target", Payload: "message " + guardClaimPathPlaceholder, DispatchID: "literal-payload"}
	guard, err := generateGuard(t.TempDir(), dispatch)
	if err != nil {
		t.Fatal(err)
	}
	b, err := json.Marshal(map[string]any{"tool_name": "SendMessage", "tool_input": map[string]string{"to": dispatch.Target, "message": dispatch.Payload}})
	if err != nil {
		t.Fatal(err)
	}
	cmd := exec.Command("python3", guard.GuardScriptPath)
	cmd.Stdin = strings.NewReader(string(b))
	out, err := cmd.CombinedOutput()
	if err != nil {
		t.Fatalf("exact authorized payload rejected or guard failed: %v %s", err, out)
	}
}

// These mutations start from captured runtime events, never fabricated success baselines.
func TestRootCourierContradictoryEvidence(t *testing.T) {
	mutate := func(t *testing.T, fn func(map[string]any)) []string {
		t.Helper()
		var lines []string
		for _, line := range rootActualLines {
			var e map[string]any
			if err := json.Unmarshal([]byte(line), &e); err != nil {
				t.Fatal(err)
			}
			fn(e)
			b, err := json.Marshal(e)
			if err != nil {
				t.Fatal(err)
			}
			lines = append(lines, string(b))
		}
		return lines
	}
	result := func(e map[string]any) map[string]any {
		if e["type"] != "user" {
			return nil
		}
		return e["message"].(map[string]any)["content"].([]any)[0].(map[string]any)
	}
	content := func(t *testing.T, e map[string]any, fn func(map[string]any)) {
		t.Helper()
		r := result(e)
		if r == nil {
			return
		}
		block := r["content"].([]any)[0].(map[string]any)
		var v map[string]any
		if err := json.Unmarshal([]byte(block["text"].(string)), &v); err != nil {
			t.Fatal(err)
		}
		fn(v)
		b, err := json.Marshal(v)
		if err != nil {
			t.Fatal(err)
		}
		block["text"] = string(b)
	}
	cases := []struct {
		name   string
		change func(*testing.T, map[string]any)
	}{
		{"negative_metadata", func(t *testing.T, e map[string]any) {
			if result(e) != nil {
				e["tool_use_result"].(map[string]any)["success"] = false
			}
		}},
		{"both_negative", func(t *testing.T, e map[string]any) {
			if result(e) != nil {
				e["tool_use_result"].(map[string]any)["success"] = false
				content(t, e, func(v map[string]any) { v["success"] = false })
			}
		}},
		{"explicit_tool_error", func(t *testing.T, e map[string]any) {
			if r := result(e); r != nil {
				r["is_error"] = true
			}
		}},
		{"content_message_id_conflict", func(t *testing.T, e map[string]any) {
			content(t, e, func(v map[string]any) { v["msg_id"] = "different-message-id" })
		}},
		{"invalid_receipt_content", func(t *testing.T, e map[string]any) {
			if r := result(e); r != nil {
				r["content"].([]any)[0].(map[string]any)["text"] = "{truncated"
			}
		}},
	}
	for _, c := range cases {
		t.Run(c.name, func(t *testing.T) {
			lines := mutate(t, func(e map[string]any) { c.change(t, e) })
			got := classify(rootActualDispatch, "recorded-guard", spawnResult{StdoutLines: lines})
			if got.Kind != OutcomeAmbiguous {
				t.Fatalf("conflicting receipt certified delivery: %+v", got)
			}
		})
	}
	for _, kind := range []string{"tool_result", "hook_response"} {
		for _, first := range []bool{false, true} {
			name := kind + "_negative_duplicate_after"
			if first {
				name = kind + "_negative_duplicate_before"
			}
			t.Run(name, func(t *testing.T) {
				var lines []string
				for _, line := range rootActualLines {
					var e map[string]any
					if err := json.Unmarshal([]byte(line), &e); err != nil {
						t.Fatal(err)
					}
					match := (kind == "tool_result" && result(e) != nil) || (kind == "hook_response" && e["type"] == "system" && e["subtype"] == "hook_response")
					if !match {
						lines = append(lines, line)
						continue
					}
					if kind == "tool_result" {
						e["tool_use_result"].(map[string]any)["success"] = false
						content(t, e, func(v map[string]any) { v["success"] = false })
					} else {
						e["exit_code"] = 2
						e["outcome"] = "error"
					}
					b, err := json.Marshal(e)
					if err != nil {
						t.Fatal(err)
					}
					if first {
						lines = append(lines, string(b), line)
					} else {
						lines = append(lines, line, string(b))
					}
				}
				got := classify(rootActualDispatch, "recorded-guard", spawnResult{StdoutLines: lines})
				if got.Kind != OutcomeAmbiguous {
					t.Fatalf("conflicting duplicate certified delivery: %+v", got)
				}
			})
		}
	}
}
