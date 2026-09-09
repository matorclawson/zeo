**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

# Zeocore Principal SeatHandover — zcp3 to a fresh successor

Read this file and handover.yaml completely, then verify manifest.sha256. This is
orientation and custody, not authority. Mutable observations in observations.json
were fetched at the stated cutoff and must be fetched again. The next runtime
claims a fresh handle and binding and files a ResumeReceipt before acting.

## Authority and cutover

Operator explicitly requested this handover and execution of a SeatHandover.
Outgoing: Principal (zeocore), handle zcp3, binding
`principal-zeocore-zcp3-20260907-hubspot`, provider Codex,
subject `profrod-principal/325801611`. Claim is registry issue182 comment5571217194.
The next unused handle was zcp4 at cutoff; re-read the journal before claiming it.
No successor is selected, spawned, registered or authorized by this packet.

Standing Operator scope: operate as Principal and implement the entire Zeocore
program under Judge/Jury/Executioner authorization, including normal push,
publication and integration. Preserve protected-main review controls; no self
approval, account impersonation, administrative bypass or lowered gates. New
handover direction pauses implementation and transfers its remaining queue.

Installed zeo0.12.0 has no native Principal SeatHandover command, and
`zeo relay resolve --seat principal --json` refuses the seat type. The executable
handover is the established `zeo.seat-handover/v1` content-addressed bundle,
issue delivery, then an append-only REGISTRY-RELEASE on issue182 after remote
preservation. Master and Sparring relay resolution returns no live instances;
this does not invalidate any journal occupancy. Do not spawn by seat name.

## What changed since the previous handover/status

The prior chat and release SOW06 said publication needed Operator approval and
Pages activation. Those holds are NOW RESOLVED:

- Zeocore0.10.0 production workflow34302583929 succeeded: full verification,
  build, OIDC PyPI publication, exact-version/floor installed-package smoke,
  and GitHub release. TestPyPI correctly skipped in the production run.
- Annotated v0.10.0 targets c5b0de9753512bb422334ffc685c4e67a56b0f0a,
  the accepted release merge from PR63. Do not retag or republish this version.
- Real PyPI JSON reports0.10.0. Its wheel SHA256 is
  8a7158e0bdf9183d496cf197893cb267094f1af5557c6c29875e89c4b08694ee;
  sdist SHA256 is c36cce3e90062537f3d677e7761fab4cbb696eecfeb785fad4bfc83259cf131e.
  These match the independently qualified staged artifacts. This handover
  re-read registry hashes; it did not repeat a fresh production download/install.
- Documentation PR64 merged as75c0270396aaf1489396406d81f9e1159e88e048.
  Its source head was1d7a9670496bf2e4e0e74b84a0eb55be298e9930; all PR checks passed.
- Pages is enabled with legacy gh-pages root and reports built. Public homepage,
  HubSpot guide, Kit guide and search index all returned HTTP200 at cutoff.
  Site: https://profrodai.github.io/zeocore/ . Release:
  https://github.com/profrodai/zeocore/releases/tag/v0.10.0 .
- No Zeocore PR is open at cutoff. Resources still has only Notion PR16 open.

Fresh main heads are in observations.json: org1a1d676c11bcf472852ad930b12d512390616f08,
Zeocore75c0270396aaf1489396406d81f9e1159e88e048,
Resources11902167912fb0eef31089da3a75c2179971d4ed,
ZEOconnectfc82b60c0d22c1e0cf4702142e4459f3ac28e198.
Local source session worktree is clean at1d7a9670, behind the new merge by ancestry.
Fetch and fast-forward after identity boot. Do not infer local main from remote.

## First task: finish the full resources catalog migration

The Operator explicitly requested a full sovereign-agent-resources update with
this release. The previous only immediate blocker, package absence on real PyPI,
is resolved. The migration is PREPARED, NOT EXECUTED. Preserve that distinction.

Use the exact Resources worktree in workspace-state.json. It is intentionally
dirty with prepared staged and untracked changes based on1190216. No unresolved
conflict remains. The original pre-reconciliation stash is
bdfb58432a54ee52e094ef54c5f75d7992d6ef22. Do not apply it over the restored work.
`pending-resources.md` contains every current changed/untracked file verbatim,
with lengths and digests, so the handover does not rely on local state surviving.
Do not clean, reset or delete this worktree or stash until final migration is
committed, remotely preserved and independently accounted for.

Execution sequence after boot:

1. Read Resources AGENTS.md, current pins, Makefile, migration writer, and pending
   diff. Fetch main and reconcile any new upstream work without old-code rollback.
2. Independently download and install exact production0.10.0 into a fresh Python3.14
   environment, checking index digest and base imports. Existing staged artifacts
   already passed this audit, but do not claim that as a new production install.
3. Run `make migrate PACKAGE=zeocore VERSION=0.10.0`. Only the migration tool may
   write root ZEOCORE_VERSION and governed pins. It checks real PyPI before writing
   and relocks every maintained resource. Do not hand-edit the root version.
4. Update verification metadata and the new resource's candidate/pending wording
   to the actual production qualification. The writer updates pin-shaped text,
   not every narrative version or captured output. Execute, then state results.
5. Run `make verify STRICT=1 KEEP_GOING=1`: all10 projects, actual installed-pin
   assertions and real declared smoke commands. `make validate` alone is not enough.
6. Commit with explicit paths and submit one complete catalog PR. Full-catalog
   scope overrides the usual one-resource-per-PR rule by explicit Operator request.
   Include Notion PR16's exact implementation and the already-merged Supabase code.
   Close PR16 as superseded only after the replacement exists and preserves it.
7. Use normal protected-main acceptance. Verify merged paths and actual installs,
   then append release-0100 closeout and update issue651.

There are eight direct Zeocore consumers to migrate. Keep Sovereign Agent1.4.0.
The immutable Creator handoff example is a deliberate transitive exception:
`zeo-creator @ git+https://github.com/profrodai/zeocreator.git@4d807f68c330a075e27c7b4714ca0ebf2e88f948`
requires zeocore0.9.0. It is not a direct governed pin; preserve its source/lock
contract. Do not upgrade to renamed/current Creator or force its transitive pin.

Prepared changes include the new examples/zeocore-0100 offline lab with HubSpot,
Kit, environment selection, fake native services, Gemini request construction,
and real notebook authoring/fixture/receipt checks. It refuses repeated output
without changing the receipt. Its scaffold still pins0.9.0 and cannot run as-is
until migration; never present it as a passing0.9 example. The lab was validated
against the candidate and actual TestPyPI0.10 wheel with authoring extras.

All nine existing resources passed at0.9. New deterministic CSV cleaning and
metrics checks now execute actual examples and verify independent row counts,
normalization, arithmetic, persisted weeks and invalid-input refusals. All direct
consumers have candidate0.10 compatibility evidence. Account tracks are linked in
new docs/INTEGRATIONS.md; user asked for exact key screens, test accounts and
production accounts for every integration. Every core lab runs without keys.

Supabase PR14 is merged at1190216. The only reconciliation conflicts were the
examples index and Supabase README; current merged implementation was preserved.
Notion PR16 head is39379b3690ffec0117cf40ce90eca1d872cfcab6 and is included in the
prepared work. Do not recreate either resource or confuse an earlier merge into
a feature branch with delivery to main.

## Completed product and acceptance boundaries

Do not restart completed HubSpot marketing, Kit marketing, explicit integration
environments, Gemini image request/effect support, authoring substrate/receipts,
notebook execution, native public service profiles, or release0.10 preparation.
Read current RELEASE_NOTES.md and the named SOW tails before any new design.
HubSpot scope is marketing only: newsletters, email workflows, campaigns,
subscription preferences and consent. No CRM expansion or sales-sequence API.
Kit is equivalent marketing scope through its supported capabilities.

Elder findings were implemented through successive review rounds, including
HubSpot full-workflow identity binding and fail-closed reads before mutation.
The consolidated PR61 preserved all three component heads and fixed an actual
worker result-publication race with atomic replacement. Later release audit fixed
optional Google/Bluesky imports leaking into fake/hosted base imports. Runtime
behavior and prior failure logs are in the complete review packets, not inferred
from grep. Prior reviewers' verdicts never transfer across changed heads.

Credentials and live marketing acceptance remain separate. No designated test
recipient or provider credentials were supplied. Kit K1 private send/schedule,
K2 immediate timestamp, K3 partial PUT acceptance; HubSpot F2 MANUAL-beta workflow
and mappings; entitlements, email rendering and actual recipient delivery still
need controlled account qualification. Do not send mail or generate billable
images on the strength of release authorization. K4's100-email bound remains
explicit. K5 source monitoring was recorded due2026-10-07 and before release;
reconcile its pre-release disposition from issue621 before asserting it closed.

The inherited private ZEOconnect Slice B → Resources C → live D queue and
meeting-v1 sequencing remain unclosed by this release. Public native Slice A is
now included in0.10. ZEOconnect main is unchanged from the predecessor handover.
Credential admission, custody, tenancy, revocation, ambiguity and recovery gates
are not proven by fake-provider labs. Re-read the predecessor packet and current
hosted-readiness/native-profile chains; do not reconstruct old ruled work.

## Documentation implementation and known limitations

MkDocs Material matches Zeocreator's visual/navigation model. Canonical Markdown
is reused through tools/mkdocs_hooks_v1.py, root guides become virtual pages, and
relative prose links resolve to site pages or actual GitHub source. The original
learning hub was moved intact to docs/learning-path.md. Search, dark mode,
mobile layout and generated API signatures are present and behaviorally checked.
`documentation` is a separate locked group; `zeocore[docs]` still means Google Docs.

`make verify` includes routing tests and strict site build. Full local gate and
source pre-push:4026 passed,4 skipped,90.26% coverage. Clean docs-only environment
passes. Independent generated-HTML check:50 pages,8535 internal links/anchors,
zero errors. Chromium search returned14 HubSpot documents; slate toggle and390px
mobile no-overflow checks passed. Operator aesthetic acceptance is not claimed.

Main-only workflow publishes gh-pages without force, explicitly requests a Pages
build and waits for its matching commit. Workflow-token pushes alone do not trigger
Pages builds. Observe current postmerge Documentation run before asserting its
last automatic deployment succeeded; the handover proves built Pages/public HTTP,
not a fresh postmerge browser test. Guides still have historical phrasing that
0.9 lacks marketing; tighten that narrative during the next docs update if useful.

## Durable records and read order

Current coordination: org issue651 (release/resources/docs).
Marketing review threads:608 and621. Environments/authoring consolidation:639.
Principal continuity mailbox:533. Authority journal:182.
All are in rodriveracom/org-zeroemployeeorg. Source PRs are profrodai/zeocore.

Read release-0100 SOW07 (this handover) after SOW06; then integration-environments
SOW09, kit-marketing SOW06 and hubspot-marketing SOW06 as historical task tails.
Their old REVIEW_REQUIRED/HELD statuses must be reconciled against current main;
merged source and fresh workflow results prevail over stale SOW status.

Full flat release/resources review at org commit
 ded05085a9520f00d9e675c1c534e30355754993:
`projects/zeocore/reviews/release-0100-review-cbb875e4-v1-20260909.md`.
128 complete records, SHA25681c37cbc7e4e9dfaee5afaeb5dd51c29fd997588590a8a392bd7e9dfaa33163d.
Full MkDocs review at org commit6562a35d9847ae7f843dfffc5c696ae61558fa61:
`projects/zeocore/reviews/mkdocs-pages-review-1d7a9670-v1-20260909.md`.
65 records, SHA256cc579f442e438907a2ec946e4d096754ac139d464510918cac006e58cfc64c3b.
Both downloads were compared to uploaded Git blobs. User requires flat Markdown,
not ZIP. Preserve append-only instruments/SOWs and exact-head evidence.

## Workspace, toolchain and successor boot

workspace-state.json is an exact local snapshot. It intentionally records the
dirty Resources tree and clean source tree. Other seats' worktrees exist; the old
"only one worker" observation is stale. Do not delete another seat's state.
Use explicit workdir assertions; never bare-commit another actor's staged index.
Secrets are not in this bundle. Do not log environment values or credentials.

The source .venv uses Python3.14 with development extras, Pandoc and FFmpeg.
Org gates require a Python with pytest: pass PYTHON pointing to that source venv
when running make verify or the normal org pre-push hook. The system Python lacks
pytest. A venv interpreter path must not be resolved through its symlink; that
would invoke the base interpreter and lose installed dependencies.
`uv sync --only-group documentation` removes dev packages from its target env;
set UV_PROJECT_ENVIRONMENT to a separate docs environment for isolation.

Successor must: verify this manifest and remote bytes; re-fetch registry and
mutable state; read BOOT-PRINCIPAL and ORG-CHART; obtain its own Operator seating,
claim the next unused handle/new binding on182; file a canonical EVIDENCE
ResumeReceipt on533 and651 containing packet digest, discrepancies and queue;
then finish the resources migration. Do not claim the outgoing runtime identity.
No principal relay address exists; issue delivery is the honest transport.

RESTING STATE: HANDOVER_ISSUED; zcp3 release follows remote preservation;
successor unseated; PyPI0.10 and public Pages delivered; Resources migration next;
provider live qualification and inherited private ZEOconnect admission unclaimed.
