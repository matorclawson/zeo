---
sow: operator-runtime-restoration
n: 102
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator authenticated Master and instructed continuation
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

Continues SOW101 at2e2681d2e5767f25579a63fe0f737d2c3322d56e. Operator reported authentication complete. The same Master session printed Login successful, executed subsequent tool calls, acknowledged resume msg_7f88d47e-a9f2-446b-8330-cb31f4d12f6d, and resumed the interrupted owners. The stale Not logged in footer is not a fresh API refusal; do not demand another login based on that footer. Authentication block is resolved by observed behavior, and the existing Master remains execution owner. Resume envelope is durable at PR676 comment5627902680. No replacement Master was spawned.

CI63 at runtime91f1090e5bddc78a906ff9d21090fe3158acb9ac ran the existing meetings package successfully with race detection, then executed the Principal release-boundary probe. Valid claimed release PASSED. Cancellation refusal PASSED. Three invalid contexts incorrectly returned AUTHORIZED and persisted action-release: supplied ClaimedOutcomeID with Store.Outcomes nil, an outcome from another project, and an outcome from another organization. A fourth case replayed an identical legitimate request after advancing Store.Now by one minute and failed with outcomes.identity_conflict, returning empty packet/receipt. The positive first release passed. These are actual local-store release API behaviors, not external provider effects or claims of a production exploit.

Direct source: meetings/store.go:476 only checks the outcome when both optional fields are present, loads no anchor scope, then admits a governed packet. Its LinkRelease call at524 stamps a new current time; outcomes/store.go:190 is idempotent only for identical full link bytes. Existing meeting tests supply neither outcome field and freeze time, so they cannot detect these cases. The repair must refuse a supplied claim with missing dependency before admission, bind the loaded outcome to the governed project's scope, and retain stable link and receipt identity across legitimate replay. Preserve valid legacy behavior under the approved contract. Root probe checks refusal leaves no action-release; it does not claim whole-filesystem nonmutation. Owner tests should also cover ownership/admission effects and truthful partial-failure behavior.

CI63 request952c3a8d93256848ac9da618497906c71be8a925fdcfd4186a9083e246539bce; log14022 SHA256d9d92aeef8213a0268562a131cd22957d567616f9474293aeeef96abd81dbcef. Accepted35b7d99 CLI validated the receipt, complete log was read, length/hash independently matched, and both embedded payload fragments were decoded and compared to the archived103-line probe SHA256c12aa94e9b89b93e5bf8d5e8a4a8520c0b57ef805828be26004db78275662db4. Initial plan installation failed before execution because one8973-byte command exceeded the8192-byte shape bound. New planv63b splits the exact payload into two smaller commands and changes no guard. The failed original plan remains archived. No candidate suite ran on the host. CI63 is complete and no test process remains from it.

Verdict msg_cc571523-fff5-4003-9562-56cc47cd4838 at PR676 comment5627946926 was delivered to the verified Master endpoint for the existing owner. CI61's six failures and CI62's cross-scope append finding remain additional required repairs. Runtime remains91f1090 at this observation, with owned edits visibly in progress; no uncommitted repair is accepted. The coordinator's proposed outcome-store assignment is only half the wiring while no real claim producer supplies OutcomeID. The recovery owner is authoring the executable packet returned in SOW100; no live recovery is authorized.

A separate mechanism block persists for Option B. After login, Master tried git worktree add for /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/optionb-relay-precedence at the verified baseacd0a4b5aecd4bb7187beb2ba9faf96c01be71f0. Its guard returned seatprofile.tool_arguments_refused. Source at accepted35b7d99 internal/seatprofile/action_arguments.go:120 explicitly allows only worktree list, and action_workspace.go:32 additionally pins action cwd and Git identities to the assigned worktree. The proposed destination is absent. Merely creating it externally would not assign the guarded owner to it. The complete remedy needs a concrete scoped provisioning and worker-assignment packet before any operator approval request; do not present a directory-creation command as sufficient. No alternate actor was used to perform the refused effect, and no guard or live authority assignment was changed. q6 is already decided, as isolation SOW08 records; this is not another design approval.

Next: consume the owners' committed repair pins and rerun the full outcomes package with archived scope and release controls in isolated CI. Then verify the executable recovery wrapper on a disposable replica and the coordinated Python/Go root-selection implementation. Master must return the complete scoped checkout/assignment remedy for review while unaffected owners continue. Full make verify remains accepted only atacd0a4b5, not the later runtime tip. Runtime pushes and live authority/service/install/persistence holds remain unchanged.

Report worktree and surviving Master endpoint are unchanged from SOW100-101. Evidence manifest: projects/zero-employee/recon/principal-zep7-resumption-and-release-probe-20260911-v1/manifest.json. All decisions and findings this turn are filed in this SOW chain: yes. This is a continuation checkpoint with active owners, not a completion or seat release.
