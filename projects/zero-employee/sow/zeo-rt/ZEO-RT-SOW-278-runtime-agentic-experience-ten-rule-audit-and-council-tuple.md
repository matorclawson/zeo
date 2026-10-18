---
sow: zeo-rt
project: zero-employee
n: 278
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 277
requested_by: "operator directive 2026-10-12"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-peer-review-20261012
last_host: matormini
last_head_sow_repo: ff75377d4367c3f32d08bbc6d20a172593840565
last_head_work_repo: ff75377d4367c3f32d08bbc6d20a172593840565
next_three_acts:
  - "Finish Part2 against actual signature/config/native receipts without expanding App grants"
  - "Review zeoarchitect PR7 aaec678f and then PR8 current fb2a0d12"
  - "Continue the merged Runtime's observation integration and two-host wake pilot from adopted contracts"
---

# Runtime agentic-experience audit before the16:00 deadline

The operator directive msg-architect-20261012T121922Z-359b29 requires an audit of ten rules. Read the exact primary standard at rodriveracom/org-zeroemployeeorg commit36cd21b9ebaf781f4956b05c5bc2bcb7360210d2, projects/zero-employee/design/STANDARD-agentic-experience-v1-2026-10-12.md. Audit canonical Runtime source36512279e0f5c7ae5f16c42a8bb9c25cdc524a72, merged through3223c9f4c8286b01bd5a02311b2e705cf3c9c0ff in PR246. This is a static, scoped audit of entry points and the liveness/operations surfaces; it does not claim every legacy command was executed. No candidate execution occurred on matormini.

| Rule | Grade | Evidence and remaining gap |
|---|---|---|
|1 No prompts by default | partly | cmd/zeo/principal.go:579 reads console stdin and principal_console_ui.go:180 renders a prompt under the console verb, without an explicit interactive flag. Most operation commands consume explicit flags/JSON. Separate the interactive adapter from noninteractive execution and return a named refusal on absent required input. |
|2 Complete versioned JSON | partly | cmd/zeo/host.go:32 offers json; cmd/zeo/organization.go:16 marshals results, but formats differ. internal/orientation/render.go:207 uses protocol_version rather than the prescribed schema field, and help emits text. Preserve adopted wire protocols; add versioned CLI envelopes rather than silently renaming fields. |
|3 Stable documented exits | partly | cmd/zeo/main.go:28 preserves commandExitError, but line36 maps other errors to1. cmd/zeo/architect_message_context.go:23 explicitly uses2. There is no complete machine-readable catalogue of semantic outcomes. |
|4 Machine catalogue | missing | cmd/zeo/migrated.go:67 routes help to orientation; internal/orientation/cli.go:200 prints HelpRoot and topics even after json was parsed at line40. It does not enumerate all Runtime commands/flags/exits/schemas. |
|5 Wait instead of poll | partly | cmd/zeo/ci_native.go:46 applies a bounded context to native operations; its line26 verb list has no explicit wait. The smart-attention model does not itself provide a user-facing original-job wait primitive with timeout and terminal result. Preserve the original job outcome rather than wrapper release. |
|6 Doctor with exact next steps | partly | cmd/zeo/migrated.go:73 selects corpus doctor or codex tooling; internal/orgwatchdog/doctor.go:36 reports configured-but-not-loaded, but does not supply a complete real cross-host prereq/next-command catalogue. Modeled repair is not executed health repair. |
|7 Errors name next action | partly | cmd/zeo/organization.go:147 names required checkpoint flags, while cmd/zeo/ci_native.go:43 emits nativeci.options_invalid alone. Add named target/reason/next action consistently without stack traces or secret detail. |
|8 Idempotent and resumable | partly | internal/orgseatregistry/attention_checkpoint_test.go:62 checks consumed checkpoint dedupe and line70 a new immutable checkpoint. Source models original evidence/checkpoint recovery, but no actual cross-host dispatcher/restart pilot is established by PR246. |
|9 Root AGENTS.md | missing | git tree36512279 has Makefile and internal/authoring/templates/AGENTS.md, but no repository-root AGENTS.md. The template is not the product operating guide. |
|10 One complete gate and pre-push | partly | Makefile:76 umbrella verify, line213 Go gate and line218 race suite are present. .githooks/pre-push:25 refuses direct pushes; qualified worker receipts/publication are the adopted safety route, not a hook executing the full gate locally. Keep that isolation policy and document the exact gate/submission path; do not weaken it to satisfy a literal local-hook pattern. |

The highest recurring token cost is source reading to discover commands and the repeated polling of original host work. First AX increment: a read-only versioned CLI catalogue for the Runtime's principal operating commands, explicit command coverage and five-command root AGENTS.md. It must distinguish implemented commands, observation-only models and unavailable live dispatcher paths. An incomplete catalogue must declare coverage; it cannot be called the whole product's completed rule4. Review this first increment through zeocouncil with exact-source native qualification. Then close noninteractive/prompt behavior, complete reporting envelopes and exit catalogue, and original-job wait. Use one small PR per gap without bypassing the existing isolated publication route or changing adopted wire schemas silently.

The six durable-continuation outcomes remain source-integrated, not deployed end to end. Actual observation/adviser contracts, dispatcher admission and a two-host wake pilot remain independent work. The AX audit does not replace Part2 actual operator signing, root config/native keychecks or consumer receiving proof. No first AX source PR or context-free end-to-end qualification is claimed in this record.

Separately closes the one LOW in Council's mechanical approval of frozen eafe1d1f: add council-inputs-56529d49.v2.json under this record's evidence, SHA25635feec9070c17d26679bd6503174ea77cbfcd0783716c66f430f37982a060728. It pins exact source56529d49531dbaa28f8f280d6af2c1f4e6b8a252, artifact847e078b9856a36b9fd5e0f304939ae964d35ffe02653717c18dcb158567d9ad and rulingA reader binding. The earlier023 tuple is historical and unchanged. Native App/config/grant receipts remain unprovided; Council code identifier .serve versus .zeocouncil is pending the Architect's exact choice before signing. The launchd labels and plists are separate from this signing identifier.
