# Rotation handover correction v2 — coordinator/client identities

**Created:** 2026-09-15 · **Last-updated:** 2026-09-15 · **Status:** HANDOVER
Corrects PRINCIPAL-CLAUDE-ROTATION-20260915-v1.md (which stays committed, per append-don't-revert):
v1 wrongly implied the running client was V4 and the coordinator was the v14 qualified build.

Verified from launchd and on-disk build records (2026-09-15 ~21:05Z):

- COORDINATOR (running): LaunchAgent org.zeroemployee.zeo.principal.succession.20260915 program
  `/Users/rodbot/.local/share/zeo-console-repairs/repair-fpuvbmz3/zeo-darwin-arm64`
  sha256 dedcd8c634e38ba6dcf63a540cd36bff28b0f36786602f761bd1c722716bd740,
  repair_commit 9446498713f46c9713c7907f5ce04c3092716b26 (activation-state.json phase
  "activated-same-session"). This is the "V4 repair" coordinator. It is NOT the v14 qualified
  build recorded in v1 for the coordinator role (v14 remains correct for the CI/publish tooling).
- CLIENT (Operator-launched): `/Users/rodbot/.local/share/zeo-console-repairs/repair-ctpohkbe/console.sh`,
  binary sha256 4266fe7837081973adfb412cf6cd20d738a5604e16c413a9eacba6c237d7d634,
  local-commit.log confirms build at detached HEAD 52f7d26 ("Make pasted inspection commands
  visible and require Enter") = V6. Client and coordinator are separate installations; neither
  is to be replaced or downgraded during rotation.
- Other repair builds present (repair-98g_8uyl, repair-f0g6ehnw, repair-igzvz0p1): preserved,
  not in use by the succession LaunchAgent.

Supported succession entry point (derived from installed implementation, commit 9446498 line
refs from the succession source):

- Operation: `zeo actor rotation create --runtime-root /Users/rodbot/.local/share/zeo/principal-succession-20260915-v1 --file <rotation-plan.json>`
  (cmd/zeo/main.go actorCommand case "rotation.create" → lifecycle.rotation.create on the running
  coordinator; status via `zeo actor rotation status --rotation <id>`).
- Plan requirements (RotationPlan.Validate, internal/lifecycle/types.go:327+):
  reviewer = registered ACTIVE endpoint, same org/project, DIFFERENT seat than principal;
  successor = PROVISIONAL endpoint, generation > 1, different endpoint id AND different worktree
  than the predecessor; threshold in (0,1); relative handover_directory; optional
  prepared_handover_command_id referencing a HANDOVER_READY lifecycle command.
- Actual store state: `zeo actor endpoint list` shows EXACTLY ONE endpoint
  (endpoint_0548b9019508415688e0, principal, ACTIVE, this session). NO reviewer endpoint exists.
- Committed handover for the prepared path: org@042ee910
  projects/zero-employee/handover/PRINCIPAL-CLAUDE-ROTATION-20260915-v1.md,
  sha256 474ae39736a4e4240f314ec2cbbb1c96037708437a279ba88865287818c97427.
