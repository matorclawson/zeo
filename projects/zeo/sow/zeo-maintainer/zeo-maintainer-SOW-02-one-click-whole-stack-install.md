---
sow: zeo-maintainer
n: 2
rev: b
schema_rev: 17
project: zeo
status: HANDOVER
lifecycle: DESIGN-MEMO
created: "2026-11-19"
updated: "2026-11-19"
supersedes: a
genre: sow
issue_first: true
requested_by: "operator directive 2026-11-19; operator directive 2026-11-18"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect
work_repo: zeroemployeeorg/zeo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeo/main
branch: zeo-maintainer/start-20261117
last_host: matormini
last_head_sow_repo: 382284b2e9fe4409e126f2156729db13d79f7d3b
last_head_work_repo: a235c0af21a893ace9ce9b90354125d0a1401d29
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Canonical records are outside this session's writable roots; HANDOVER is to the established Architect filing route, not a stand-down from implementation."
next_three_acts:
  - "ZMAIL_INSTANCE=zeo-maintainer zmsg inbox"
  - "Read the returned Runtime10:00Z and owner12:00Z packets; bind actual artifacts/contracts to the release profile."
  - "Implement installer/doctor against adopted owner interfaces; route exact committed-head gates through zeoconnect."
restaufwand: 14
abweichung: SCOPE-CHANGED
done_when: "On the admitted Linux path: make verify && make verify-install && make verify-pilot && make doctor -> exit0; real installed probes and all seven pilot receipts required; install/pilot/doctor targets are NOT IMPLEMENTED at filing."
scope_check:
  deliverable: "One-command installation of the complete declared ZEO profile, including operator dt-apps, with installed-system doctor green."
  supported_capability_gap: "Current zeo helpers validate metadata, render a guest unit and stage one payload; no complete installer/doctor or compatible artifact set is held."
  smallest_change: "Assemble existing owner releases and lifecycle interfaces; add distribution install orchestration and bounded installed-system probes. No new runner, registry, scheduler, credential store or environment backend."
  maintainer: "zeo-maintainer owns assembly/install/doctor; component owners retain source; Runtime owns releases/signing; Architect arbitrates unresolved ownership."
  delivery_effect: "Removes manual component assembly and actor-held availability; preserves the one-seat milestone and exposes missing artifacts/contracts rather than expanding preflight indefinitely."
ledger:
  - claim: complete-profile-one-entry-install
    state: DRAFT
    commit: none
    check: "Pending make verify-install on a fresh supported Linux host using Runtime-qualified prebuilt artifacts; interruption/rerun identity/state checks included."
  - claim: runtime-owned-release-signature-consumption
    state: DRAFT
    commit: none
    check: "Pending: reject wrong signer/digest/architecture/contract; use Runtime-owned trust/bootstrap interface, no maintainer signing authority."
  - claim: installed-profile-doctor
    state: DRAFT
    commit: none
    check: "Pending make doctor over actual installed instances; missing or unknown required probe cannot exit0 or print GREEN."
  - claim: single-host-one-seat-seven-demonstrations
    state: DRAFT
    commit: none
    check: "Pending make verify-pilot with real App/Pomar/Runtime/model and timed stopped-VM alert receipts."
---

# SOW-02: one-click installation of the whole ZEO profile, ending in doctor

**Created:** 2026-11-19 · **Last-updated:** 2026-11-19 · **Status:** HANDOVER for canonical filing; implementation in progress, not delivered.

## 1. Authority, filing identity and scope

The original mandate and SOW-01 remain binding. The council's seven-point Linux/one-seat milestone and the operator's platform/consumer and App/Pomar orders remain acceptance requirements. The new operator direction is DIRECTION-operator-dt-newsletter-app-2026-11-19.md, received through msg-architect-arch-dt-newsletter-direction-20261119: install the whole ZEO stack in one command, including dt-apps and dt-newsletter, with make doctor green at the end. Runtime owns releases/signing. This seat is the distribution maintainer, not the Architect or the newsletter implementation owner.

The fresh local canonical lookup reports only SOW-01/rev a and next n2. The earlier evidence-folder SOW-02-single-host-one-seat-pilot candidate has no returned canonical filing receipt. THIS whole-stack candidate replaces that unfiled filing request; the older draft is preserved as history and its seven acceptance points are retained below. Never file both as n2. If the integrator has already filed the older candidate elsewhere, return its exact record_ref and assign this new work the actual next n/rev through canonical tooling before committing; do not overwrite a filed record. Generated predecessor/corpus fields belong to the integrator/tool, not a hand-authored claim.

schema_rev18 is retained from the binding charter. The local doctrine header/skill teach17 and are dated August; this mismatch is disclosed for canonical governance rather than silently downgrading the charter. The local branch/ref is not fleet-visible merely because it exists; filing must return a pushed record_ref and governance verdict.

## 2. Deliverable and entry point

Deliver one signed, versioned installation entry point, provisionally named zeo-install to avoid shadowing Runtime's existing zeo CLI. It consumes a selected Runtime-qualified release and complete profile on a fresh supported Linux host; it installs prebuilt payloads, configures connectivity/identities/state, starts supervised services, reaches onboarding and finishes by invoking the installed release's make doctor. The installed bundle supplies that Makefile and the doctor executable; users do not clone component repositories or obtain a compiler to install.

The exact published download command/URL/trust bootstrap is part of Runtime's release contract and is NOT invented here. A curl-pipe command is an operator example, not a requirement to execute unauthenticated input. Necessary model/provider credentials, organization choices and an approved tailnet join may be requested; manual per-component infrastructure assembly is not allowed. A headless VPS must have a clear authenticated access path.

The operator profile includes all declared required apps, explicitly dt-newsletter. A missing required artifact/refused capability means INCOMPLETE/FAIL, never silent omission. Public independent-adopter and authorized operator profiles may have different app entitlements; the product must state the difference and never call a reduced profile the full requested operator stack. Independent adoption must not require our private source, credentials or infrastructure. Private dt-app visibility remains with its owner/operator; an installer mandate is not permission to publish private repositories.

## 3. Complete component catalog and retained owners

This is the release bill of materials to resolve against owner packets, not a declaration that every row has a binary or daemon. Each actual payload needs source/version, architecture/OS, digest, Runtime release identity/signature, dependency/contract pins, state compatibility, install/config/health/stop/recovery interface and owner. Apps/tools/libraries remain distinct process classes.

| Required role / payload group | Owner and boundary | Current release/install limit |
|---|---|---|
| Runtime control, canonical identity/desired feed, seat tooling and released kit | zeo-rt; Ledger owns OCCUPANCY schema; Runtime owns execution/release/signing | Linux tool build is not the admitted platform daemon/creation caller; proposal10:00Z pending |
| Pomar environment coordinator, observed directory, host agents, guest session keeper, qualified native adapter where needed | pomar; pomar-cc CLI surface | Backend/profile/grant and qualified artifact return pending; no duplicate placement manager |
| Messenger API, zmsg clients, wake/delivery/notification and backup | zeomessenger | Independent service principal and bootstrap/release packet pending; source/queue presence is not delivered alert |
| Connect WEB/Broker/intake, credential/delegation integrations and names/ingress | zeoconnect | Owner supplies actual Linux install/custody; no credentials in apps |
| App API, Next frontend, publication tool and owned terminal client/gateway | zeoapp source; Runtime/Ops installed custody | No adopted browser terminal or qualified install bundle; renderer implementation not started |
| Agenda daemon and one-shot clients; existing host scheduling | Agenda component, zeo-rt-sched timing, Runtime/Connect authority | No adopted tuple; effect guards remain; existing timers must not be duplicated |
| Organizational coordination CLI/monitor/board | zeoarchitect source; Architect runtime custody | Linux supervisor/signature/lifecycle adoption pending |
| Controlling report and reaper jobs | zeocontrolling with Runtime cadence/custody | Linux lifecycle contract due12:00Z; retain existing jobs until owned cutover |
| Recorder/evidence/artifact facilities | Actual runtime/Linux owner requested from Architect | Linux attestation/custody and compatible release not qualified |
| Shared schemas/libraries and coding-agent tool pins | Actual capability owners; Runtime release closes the set | Bootstrap contract repo name is not adoption; exact authoritative source pins required |
| Consistent backup/status/recovery jobs | Reuse component/Runtime custody and owner-approved consistency mechanism | No actor-held availability or copying live databases as a backup substitute |
| dt-newsletter web workbench | zeonewsroom until dt-newsletter seat exists; Connect owns provider draft adapters | Repo/scaffold/slices and release payload not yet held; required operator-profile member |
| Other dt-apps and their source/tool integrations | Existing owners: contentcreator/contentengine, fetch, library, newsroom, creator, branded-image roles; confirm real catalog/aliases | Explicit actual payload list required; names do not imply daemons or license/publication clearance |

Seat tools include version-pinned zeo/zmsg, workspace/environment access and supported coding-agent harnesses/authentication modes. They do not receive private developer login state by inheritance. Newsletter's fetch/library/newsroom/creator/image integration stays across schema-checked JSON boundaries; this seat does not reimplement its editor, template validator or connectors.

## 4. Installation order and bootstrap groups

The final order is derived from adopted owner dependency contracts and the existing InstallAfter graph. Runtime/Messenger mutual runtime dependencies are not falsely forced into a DAG; all required configuration can be staged before their admitted bootstrap group starts. A cycle with no owned bootstrap interface is a named blocker, not guessed credentials or a manual user workaround.

| Phase | Distribution action and required proof |
|---|---|
| 0 — resolve | Select exact complete release/profile and Runtime trust root; validate signatures, component/contracts/state compatibility and access entitlements. No unverified remote commands. |
| 1 — host | Check supported Linux/version/architecture, systemd/cgroups/filesystem/network/clock, free resources and required privileges against qualified measured profile. No Docker prerequisite or nested-VPS assumption. |
| 2 — stage | Fetch full required payload closure; verify bytes/digests/signatures/platform; stage without replacing live state. Reject missing required apps. No source compilation in normal install. |
| 3 — allocate | Use Runtime/Connect owner interfaces for organization identity/callers/service accounts and protected state/configuration references. Distinct custody and quotas; never reuse builder credentials or create a second seat registry. |
| 4 — core bootstrap | Stage Runtime/Connect/Messenger configurations as a compatible group; initialize only through adopted fresh-org bootstrap. Start services under systemd using admitted principals and verify real authenticated readiness. No guessed bootstrap grant. |
| 5 — connectivity | Apply approved Connect names, TLS/tailnet/delegation and host-agent access. Operator newsletter.zeo.ac remains tailnet-only, never Cloudflare-proxied/public. Other adopters use their own namespaces/infrastructure. |
| 6 — environments | Start Pomar coordinator/agents, reconcile desired and observed identities; prepare the one noncritical seat environment/guest keeper through supported contracts. Runtime retains placement authority. |
| 7 — platform services | Install/start App, coordination, Agenda, Scheduler, Controlling and Recorder roles with actual service/config/state boundaries; establish backup/status jobs. No User-less system-root template adoption or duplicate timer. |
| 8 — applications | Install complete profile dt-app payloads/assets/dependencies and owned service units; connect their existing JSON interfaces and Connect adapters. Keep credentials outside app packages. |
| 9 — onboarding | Create independent org/seat/workspace through Runtime/Pomar, accept necessary model/user choices, configure explicit budgets/permissions and expose the authenticated App/workbench access route. |
| 10 — doctor | Invoke make doctor from the installed release home against the actual instance. Report success only if every required installed-profile probe passes; missing auth/artifacts/interfaces remain incomplete. |
| 11 — qualify | Run the seven real pilot cases and profile app acceptance on the exact candidate. Preserve original failed/partial receipts; install health is not full release acceptance. |

One command resumes a transaction after necessary user choices. The same entry point handles interrupted/rerun installation without a second organization, inconsistent state, duplicate jobs or silent account takeover. Distribution progress state may track installation phases; it is not a new organizational registry. Runtime owns admitted live switch/re-pin/release actions and their receipts. Irreversible migrations require consistent backup and an explicit recovery path; never promise unsupported rollback.

## 5. Installed-system doctor: actual checks and truthful exit

make doctor is NOT IMPLEMENTED today. The current Makefile has verify only. The planned installed target invokes the packaged doctor against release/profile/instance context. No source tree, Go compiler, developer credentials, active model actor or untrusted imported PASS document may be necessary to obtain its verdict.

Every check emits a bounded machine-readable result plus concise human status, binding release/profile/component pins, target/instance identity, timestamp, actual probe, owner, observed result and remediation. Required checks return PASS/FAIL/UNKNOWN/NOT_IMPLEMENTED; any non-PASS makes the command nonzero and forbids GREEN. Optional roles must be declared optional in the signed profile, never skipped retroactively to reach green.

| Probe group | Actual installed behavior required; presence alone is insufficient |
|---|---|
| Release/platform | Verify Runtime-qualified signed closure, target/installed artifact identities and compatibility; inspect actual service identity/bind/custody/config readback. |
| Supervision | Required systemd services respond to owned authenticated readiness probes; correct boot/restart/config state. Actor-termination/reboot behavior is separately demonstrated under the controlled pilot. |
| Organization/seat | Actual canonical identity and admitted caller map stable org/seat/revision to the exact Pomar environment and session generation; unknown/stale observations fail, never silently re-place. |
| Messaging | Bounded idempotent diagnostic delivery through the real owned transport to a dedicated authorized probe recipient; STORED/queued alone is not delivered. No business-message replay or operator spam. |
| Connect/credentials | Real delegated principal, scope/audience/expiry and protected credential-reference usability through owner interfaces; no keys printed or copied to an app. |
| Pomar/session | Live directory/heartbeat and an admitted diagnostic session/transport check against exact identity; no injection into a user's working terminal, no replacement session masquerading as continuity. |
| App | Authenticated API/session/listing and expected frontend routing/assets backed by the actual instance; public200, local-shell fixtures or a readable store are not integration readiness. Human rendering and real PTY interaction remain pilot proofs. |
| Agenda/scheduling | Admitted registration/status/cancellation and bounded diagnostic occurrence/delivery through the real configured authority. Structural validate/render and source fire exit0 alone do not pass. Preserve existing timer ownership. |
| Coordination/Controlling/Recorder | Owner-defined real bounded health/workflow/metadata probes under actual service principals; no store import/CLI existence substituted for functionality. Missing Linux attestation or unattended custody is not green. |
| Backup/recovery health | Actual configured consistency mechanism, initial checkpoint and current owner health/integrity readback, with exact instance/schema scope; full clean-host restore is a separate release acceptance case. |
| App catalog/newsletter | All required app releases respond through authorized ingress and integrations. Newsletter template validation works through its real app interface; route policy is tailnet-only with applied owner readback. Provider credentials/delegation are checked through Connect, never returned to the app. |
| Model/seat tooling | Approved installed tool versions and actual authenticated route/admission/budget health; no API-key-to-subscription equivalence assumption. Bounded paid task execution is the explicit pilot step, not an uncontrolled routine doctor side effect. |

Health/doctor does not certify all destructive/recovery/visual scenarios. The seven acceptance gates and application-owner qualification remain distinct, and a green doctor cannot relabel them. Conversely a passing source gate does not mint green installed health. Probe endpoint names/commands are adopted from owners, not invented /healthz routes. Unknown required interface stays NOT_IMPLEMENTED.

Doctor never sends a newsletter, uploads an external draft, opens a public listener or stops a live seat merely to check health. Those effects remain the application's intentional operator action or the controlled pilot/owner qualification. A standard install can verify Connect capability readiness without an unasked provider write.

## 6. Newsletter boundary retained in the profile

The new app is private/operator-facing and tailnet-only. Its owner implements the side-by-side Markdown/email preview, versioned Rasa template and validation, immutable sent-history, source integrations and2x image checks. Connect implements HubSpot draft upload first, then Loops and Kit; credentials remain in Connect. Upload creates a draft only; sending remains the operator's click in the provider.

Distribution packages the qualified app and connectors, configures its role/namespace, enforces declared profile completeness and probes installed readiness. It does not invent the newsletter repo, publish its private source, launch its Claude seat, register its mailbox, embed provider credentials or substitute another app for the workbench. The direction names zeonewsroom/Messenger/Rescue/Connect owners for those actions. Missing app artifacts block the full operator-profile claim; unrelated core installer work continues.

## 7. Seven-point installation milestone retained

P1 clean host + one pinned entry point; P2 required services survive builder-session end; P3 real organization/seat through Runtime/Pomar; P4 App list and real resizable terminal; P5 detach/reconnect SAME immutable session and survival of separate App/host-agent restarts; P6 bounded real-model task with independently checked output; P7 stopped seat VM -> FAILED/UNREACHABLE view and DELIVERED owner alert within60s.

The management App/directory/alert path must remain outside the VM being stopped. No nested virtualization, live fleet migration or keeper-restart PTY recovery is assumed. Scheduler's existing8min miss grace/60s scan cannot prove P7; obtain qualified independent observed-VM monitoring and delivery without retuning unrelated schedules by inference. All seven demonstrations remain NOT_DEMONSTRATED.

## 8. Present evidence, work units and concrete dates

Carried product head145c2ae3e862590e62b7e1d1206bb54dc50b5623 has18 matching product files. The actual Linux make verify atddd4666fc895244d87770ab629778856bbb0201e passed vet/race5packages, exit0; original log SHAad31f3462f88c57080f5ca987d37b5df97ef0bbd6e67b59dc079c9f573aa7331 matches. The newer head is docs-only; no new-head execution, before/after cleanliness log or installation is claimed. The helper code is preflight, unit rendering and local staging, not the installer/doctor. No Mac build/test is allowed.

The register had356 IDs at145c2ae3. This packet proposes12 neutral public additions, ZEO-23-01..12, for whole-stack application profiles, Runtime-signed release consumption and installed doctor; all previous IDs remain. The public patch is documentation/requirements only and does not implement targets.

First concrete SOW/component-order/doctor packet target:19Nov03:45Z. Runtime desired-feed/caller proposal/SOW committed for10:00Z; relevant component packets/updates due12:00Z; this seat's service inventory remains due18:00Z. These are planning/interface deliveries, not implemented endpoints or an installation completion date. Actual full operator-profile install ETA is UNKNOWN until owner artifacts/adopted interfaces and the newsletter release are supplied.

restaufwand14 counts seven implementation packages (catalog, signed closure, host/profile qualification, transactional installer, service/connectivity bootstrap, doctor, operator-app packaging) plus the seven real pilot demonstrations. It is not hours, cost or percent complete. Missing component capability is assigned to its owner under RULING-476; scope expansion is explicit here, not a new generic runner project.

## 9. Filing, governance and carry-forward

Canonical records are outside this session's write profile. The established Architect route carries this exact candidate plus evidence manifest, then returns full record_ref and governance result. Local --locate/--inbox were run from the records checkout: next2; no open questions in that local view; branch382284b2e9 is not contained in origin/main. That is not a current remote-main absence claim. The older n2 filing request is replaced only if unfiled; if already landed, the integrator preserves it and gives this file the correct next identity.

RULING-476 scope_check is explicit: this seat assembles supported capabilities and owns a usable installed result; runner/resource controls, placement, schema/credential custody and release signing remain with their capability owners. The latest operator instruction commissions the whole-stack install scope; no extra approval committee is introduced for routine choices.

Channel audit — all decisions/ruling-requests this session are filed in the SOW chain: pending canonical integration of THIS file. The exact exception is this managed-profile handoff; no pushed filing is claimed. Prior new-SOW request remained unconfirmed and is superseded as described above. The incoming direction was answered with scope and first ETA, not with an installation-complete claim.

Resume: read this SOW, the owner service matrix and pilot dependency case; obtain missing returned heads/interfaces rather than starting another inventory cycle. Implement the smallest installer/doctor slice against Runtime-adopted artifacts, then run the exact committed-head source/install/pilot gates via zeoconnect. End with installed make doctor and actual evidence, never a manifest flag or a synthetic PASS file.
