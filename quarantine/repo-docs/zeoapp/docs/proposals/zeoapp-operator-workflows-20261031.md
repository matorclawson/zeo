# Operator workflows: reconciled source

sow: zeoapp-SOW-34 rev15

Operator direction: Architect `msg-architect-architect_zeoapp_workflows_1354`,
31 October 2026. Source delivery ZIP SHA-256
`e889f729d7266106e4da8801a9cf9a123a5ef98db3bb75b3fabbccf25d239243`.
Read the supplied review README and acceptance walkthrough before integration.
Only source patches 0001 and 0002 are incorporated. Private replay, screenshots,
snapshots and patch 0003 stay outside the repository.

The resulting screen separates incoming operator requests, explicitly authored
Architect delegation drafts, and personal work. Requests open complete supplied
instructions and exact copy text on a full page. Responses remain local drafts,
bound to task ID and source digest; changing a request cannot inherit an answer.
Organisation is primary navigation. No send, approval, execution or authoritative
source-completion service is introduced. Dependencies, lock and closed Core union
are unchanged.

## Reconciliation

- Base is af1670f55a186bbba3ac3c6f470bf5c1b4aeeb59, the installed frontend:
  includes 5c42 copy wrapping and af167 task codes/full supplied instructions.
  Patch 0002 conflicted only in workspace-views; merged its draft routing and
  exact code search while preserving these full-text fixes. The new full-page
  copy block wraps the original text; no command text is executed.
- Preserve the existing owner freshness contract: seat feed and individual
  observations expire at 1,200 seconds; Controlling at four hours with per-source
  freshness. Refresh failure withholds current owner facts. Lease loss removes
  organization query caches. These checks were missing from the supplied new
  Organisation view and are restored here. Task last-good retention is labelled
  and bounded by the valid read lease, as requested by the delivered design.
- 69aca87 personal proxy changes only two Python files and a browser fixture:
  that frozen qualification input remains separate; no private route is enabled.
- 6e2f579 message plaintext branch changes server/message parsing and fixture
  dates. It is preserved, not silently folded into this UI change.
- 9ee9e8d Core React trial changes dependency pins, renderer adapters and backend
  projections. It is preserved as an independent trial; this delivery explicitly
  keeps the existing Core pin/union, so none of its dependency changes are copied.
- 8ccf0a4 Hetzner ingress contract is documentary. This frontend change does not
  implement or install that persistent receiver.

## Acceptance and verification

Browser tests are migrated from the removed drawer/sidebar/daily-plan UI to the
new queues and full pages. They cover exact code lookup, full copy text at 390
and 1,440 px, project filtering without refetch, local response reload and changed
source rejection, distinct delegation/personal persistence, escaped personal
text, notes, generic drafts, read-lease loss, last-good task refresh, stale owner
facts, and preserved commitment/message provenance controls. Inferred daily-plan
assertions are replaced with checks that personal dates/task deadlines never
fabricate a recorded owner promise. The workflow-model unit cases from patch
0001 are included.

Author Mac: source-only `make ci-static` PASS. No delivered candidate code,
TypeScript compiler, npm build, browser test, model import or replay ran here.
Build, unit/browser acceptance and the unchanged full native gate are NOT RUN
for this head. The delivery's claimed 45 tests are peer evidence for its own
source, not qualification of this reconciliation. Build/test venue remains
ENG-UK under the active Architect cover dispatch, pinned launcher/watchdog,
existing bounds and current source/material admission. The actual zeobuild
UID504 read of the mandated cover slot/log paths returned Permission denied;
Architect is asked to provide the admitted control path/access repair. No other
identity or alternate gate path is used.

Promotion requires the exact-head ENG results, ordinary Council cover review,
Architect signature and the established install path. The currently installed
AF frontend and B20 backend are untouched. Live delivery, durable Agenda sync,
terminal attachment and independent Hetzner hosting remain separate acceptance
conditions and are not claimed by this patch.


The pre-execution acceptance review also fixes the inherited personal-sync
settings selector and an inconsistent stale commitment fixture (9.4h is current
under its actual 24h threshold; use a 25.5h fixture). The normal Makefile is
unchanged. The ENG controller selects VITE_AGENDA_PERSONAL_READY=1 only for the
mocked wire-fixture full test build, so all existing sync cases actually run.
It then rebuilds with the default flag off and exercises the read-only suites
and the explicit build-profile visibility/no-auto-sync assertion again. A
fixture build is never an install, and no private route is activated. Profile
selection and default-profile coverage are explicit, not silent skipped tests.


## Native R2 receiving and response-version repair

Actual17ea native R2 ran15:02–15:19Z. Preceding native controls and frontend
build/typecheck completed; full makeverify exited2 on four browser failures
(29passed). The failure assertions confused rendered line breaks with textContent,
assumed a source read had written localStorage, changed a card digest without its
required envelope digest, and required a navigation label that excluded its count.
The repairs retain those acceptance conditions: inspect rendered text, allow no
storage write, supply a coherent changed snapshot, and match the counted label.
No passing receipt is transferred to this successor.

Static counterexample APP-RESPONSE-VERSION-01:17ea recognizes a response using an
Answering line in editable body text. Editing that line for a new source lets an
old answer appear prepared/restored for the new request. This successor binds the
full canonical SHA256 digest in the existing opaque Draft.id (117characters,
within the established200character ID allowance), which the generic body editor
preserves. Body/footer text cannot change that identity; task ID and Architect
recipient must also match. Canonical header/footer parsing preserves multiline
titles and authored marker-like paragraphs. Generic edited/unbound legacy drafts
remain in Messages and never silently acquire a version binding.

The Draft JSON shape remains exactly id/taskId/recipient/body/updated; workspace
schema/storage key, Agenda wire document and server source are unchanged. Read
owner PersonalDraft/personalID contract source: opaque IDs are nonempty, trimmed,
no NUL/newline, maximum200; no UUID-only restriction. No new wire field or server
migration is assumed. Unit and real browser cases rewrite only editable body
metadata against a valid new source envelope and require no prepared/restored old
response, while preserving the authored draft bytes. Native pre-repair and fixed
counterexamples will distinguish actual semantic failure from import/tool errors.
All new candidate execution remains NOT RUN until the fresh admitted gate.

## Review repair APP133-AUTHORED-ANSWER-LEASE-LOSS-01

The passing D72 R3 original is retained unchanged. Independent review found that
source lease loss unmounted TaskPage and discarded edits made before Save. Input
and mode edits now retain a labelled response recovery in the existing personal
Draft store. Its machine-owned ID/task/source context is frozen when writing began;
changing source cannot rebind it. Recovery preserves authored whitespace verbatim
and never counts as a prepared response. Explicit Save with a matching source is
still required for preparation; no delivery, approval or source completion occurs.
Source caches still clear on lease loss. Recovery remains readable under Messages
and reloads locally; browser-storage failure retains the existing memory/warning
semantics, not a false durability claim. Added 403 and expiry browser controls and
unit checks for recovery/mode/whitespace/source-change/explicit preparation. Native
old-D72 meaningful failing browser control and repaired whole gate remain NOT_RUN.
