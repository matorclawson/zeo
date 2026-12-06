# Followup toward executed CI

PR1 head44870d924ba24ec510de4a5728149c216dc06075 has pending pipeline4:
https://mac-mini.tail29b7b0.ts.net:8443/repos/20/pipeline/4/1.
PR2 head48a7350bf6d9d905a5fe0ce61f7884ac803e53cd has pending pipeline5:
https://mac-mini.tail29b7b0.ts.net:8443/repos/20/pipeline/5/1.
These are historical heads after subsequent corrections; each new head requires
its own readback and execution. Both PRs remain drafts and PR2 retains PR1's base.

## Observed, unknown and access

GitHub still reports PENDING. That says nothing about scheduling cause. The
read-only pipeline API returns401 without authentication. No scoped developer
credential location/context was found; no other session credential was used.
See `woodpecker-access-request-20260919.md` for the exact identity/scope request
and administrator command to return sanitized pipeline/worker/queue diagnostics.

A separate read-only inspection of the installed worker policy found:
`worker-admission-runtime-v1/local-ci/workers/org-worker-20260914-v4/policy.json`
under the existing Woodpecker runtime. Its repository is
`rodriveracom/org-zeroemployeeorg`, labels are
`platform=linux/arm64,pool=zeo-canary-20260914,repo=rodriveracom/org-zeroemployeeorg`.
Latest retained observation was RECONCILED at2026-09-19T00:07:02.747077Z.
This policy excludes zeoapp. It is **not** a current all-worker inventory, live
capacity proof or proof of the full reason pipelines4–5 are pending. No token
field was accessed, worker label altered or existing workload interrupted.

Approval requirements, queue pause, matching/live worker availability, capacity,
waiting_on_deps and execution failure each need direct sanitized API evidence.
They remain UNKNOWN, independently of the inspection401. The Linux static job
has no native dependency and can execute as soon as a matching authorized worker
is admitted; do not broaden the org worker filter or reuse its authority ad hoc.

## Static success is not native readiness

The static workflow emits only `ci/woodpecker/pr/app-static`; it contains no
native-success marker or native publisher credential. Native receipts/checks
remain separately owned by the admitted protected controller.

Read-only GitHub inspection found effective main rules `[]`; ruleset23681818
named main is **disabled**, contains review/deletion/non-fast-forward rules but
no required status checks. Branch-protection inspection returned404. Therefore
server-side enforcement of a required native check is **NOT established**.
Draft status prevents these drafts being merged normally, but is not a permanent
replacement for required-check protection. A green static check could otherwise
be the only green context. Do not describe that as complete validation.

Administrator must review `ci/native/required-checks-proposal.json`: activate the
existing ruleset with both separate required checks, up-to-date base validation,
actual admitted publisher IDs and coverage for the stack base, preserving review
and bypass restrictions. IDs must come from the existing publishing identities,
not invented values. This is prepared configuration; no ruleset was mutated.
After application, verify both effective branch rules and a missing/failed native
check blocks readiness. Neither automated enforcement nor native success is
claimed before those observations exist.

## Existing native venue preparation

`ci/native/enrollment.json` and `scripts/ci/native-v1.sh` remain the unsigned
(ad-hoc signatures only, no Developer ID) recipe through the existing controller:
Xcode26.3/17C529 + SDK26.2, arm64, pinned SwiftTerm cache; PR2 additionally needs
Newsroom1d7b3e99 with frozen uv dependencies and a provisioned read-only `.venv`.
2CPU/4GiB, one active request, proposed45-minute bound; the existing owner admits
capacity against shared AIPEMedia1 allocations and qualification work first.
AppKit-dependent tests need an unprivileged guest Aqua session. Real-window UI
acceptance remains separate. No alternate guest/controller/framework is created.

Required export handoff for existing venue owner: retain authenticated nativeci
receipt and bound full log, exact head/base/plan/toolchain identities, unsigned
Operator bundle + renderer/Info.plist hashes, installer helper/test evidence,
and Newsroom compile/service/save/restart logs. Export must be bounded, scoped to
that request, path-safe and digest-verified before guest retirement; missing logs
or incomplete cleanup remains UNKNOWN. Candidate-reported hashes are not a
substitute for trusted export/custody. No credentials or host directory mounts.
Current controller returns bounded log/receipt frames; no bundle export is assumed.

Runtime request-validator patch and regression cases are ready separately; see
`runtime-ref-patch-20260919.md`. Go tests and native gates remain unexecuted until
the corresponding existing worker admission is available. Signing/notarization
and release publication are subsequent work and are not invoked by this followup.
