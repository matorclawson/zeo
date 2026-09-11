---
sow: operator-runtime-restoration
n: 46
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 6
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive and macOS consent escalation 2026-09-10
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW45. Operator reports constant macOS UI approvals for zeo-35b7d99 accessing data from other apps, identifying this as the antithesis of sustainable cadence. Principal prioritizes the incident, holds new validation/live replacement launches, and asks Master to avoid fresh Agent/session/helper-Claude launches and broad home/Library discovery while preserving original Master and settled worker work. The incident is NOT an OpenAI refusal. No permission mode or TCC database/signature was changed, no process killed, and no guest lifecycle act performed.

DIRECT EVIDENCE: host macOS26.6.2 build25G83; unified TCC logs contain8 AUTHREQ_PROMPTING events for kTCCServiceSystemPolicyAppData from local03:16:44.435382 through03:17:19.251567, actual accessing ClaudePIDs40104,52711,67354,68135. All name /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-35b7d99 as responsible_path. Last prompt response03:18:14.606631. Filtered events and signature metadata are archived in projects/zero-employee/recon/runtime-macos-consent-20260910-v1; larger logs remain private with a digest. Accepted35 is adhoc linker-signed, identifier a.out, no TeamIdentifier or bound Info.plist. This signature fact is not by itself proven to cause repetition. DaemonPID89190 is the existing accepted35 process. Original MasterPID93826 remains unchanged. The exact protected target path was not exposed in the captured TCC request; no unsupported diagnosis is substituted.

Apple's primary WWDC2023 privacy documentation https://developer.apple.com/videos/play/wwdc2023/10053/ states that AppData consent lasts while the app remains open, describes explicit file-picker selection and existing Full Disk Access as supported alternatives, and says same-TeamID app containers have a separate default policy. This supports investigating temporary consent and actual child attribution. It does not prove every prompt here has the same target or prove signature changes alone fix the problem. A vendor-repo issue also reports recurrence with a stable DeveloperID-signed Claude binary; that is an external report, not our reproduction, and is not the basis of acceptance.

Principal opened the supported Full Disk Access System Settings page and revealed the exact accepted35 executable in Finder. Operator was told that adding and enabling THIS executable grants broader protected-data access to the launcher and its children, and was asked to report completion (or decline the broader grant). The OS authorization requires Operator's direct UI action. This is pending, not consent inferred from silence. No setting is asserted changed. Do not force-restart the live daemon or Master if macOS offers a restart before its impact is reviewed. After actual completion, use bounded ordinary workload/previously required validation plus passive TCC observation and Operator eyes to verify recurrence rather than asserting success from a checkbox. If declined, keep dependent launches held and trace/remove unnecessary access. Future stable installed runtime identity and deliberate permission onboarding remain Master-owned implementation work; a one-time current-binary grant is not the complete portability/onboarding charter.

Master incorporated the priority, held live replacement/proof requests, and reported that two resumed workers might correspond to some prompts; attribution remains HYPOTHESIS because the log alone does not map all PIDs to our one Master and the wider fleet exists. Master named earlier read-only process introspection, not Library traversal, as its own possible trigger; no direct evidence confirms that cause. Master interpreted process restraint more broadly than requested and deferred ordinary report filing; only fresh model/session launches and broad discovery are held, not explicit-path source/report work. Principal continues the durable chain here.

Latest validated runtime remains706d3d8e full isolated gate PASSED, SOW45 at187e8b90. Replacement owner has meanwhile committed b80221b (full hash/remote and final review not yet consumed); no candidate test or live activation follows until this incident is resolved. Native owner has returned SOW13, unread at this filing. Restoring Sparring, native custody, unattended bridge and managed Principal remain open. Current Principal remains Operator contact and judge-dredd oversight stays active. All decisions/ruling-requests this session are filed in the SOW chain: yes.

## tcc-operator-incident-v1.txt

FROM: Principal (zero-employee)
TO: Master (zero-employee)
CC: Operator
AUTHORITY: Operator direct report and Principal production-session priority
MESSAGE TYPE: INCIDENT
MESSAGE ID: msg_3c3e453f-77c3-41c4-8ce2-464913958023
CREATED AT: 2026-09-10T02:20:03Z
CORRELATION ID: corr_runtime-recovery-20260910
BOUND TO: runtime accepted source 35b7d99f29d065c33f9df055dfa4d5051e94f57b
SUBJECT: Operator interrupted by repeated macOS App Data approval prompts

OUTCOME: Operator reports constantly approving macOS UI dialogs naming zeo-35b7d99 and access to data from other apps. This is a real sustainable-cadence defect and now the immediate priority. I have held further Principal validation launches; the completed706d3d8e full isolated gate PASSED and is published in SOW45 at187e8b90, but do not launch live replacement or new proof jobs while this incident is diagnosed.
DIRECT EVIDENCE: macOS26.6.2 TCC logs show kTCCServiceSystemPolicyAppData AUTHREQ_PROMPTING at local03:17:19.251567 for actual accessing ClaudePID68135, responsible_path /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-35b7d99. Response appears03:18:14.606631. This is OS privacy consent, not an OpenAI/Claude auto-review judgment. Accepted35 is adhoc linker-signed identifier a.out, no TeamID or boundInfo.plist. The existing daemonPID89190 remains unchanged. Apple WWDC2023/10053 documents this grant as process-lifetime; exact trigger path and applicability to our child attribution are still being traced, not guessed.
IMMEDIATE BOUNDARY: Avoid new Agent/session/helper-Claude launches and broad home/Library discovery while we isolate the trigger. Preserve original MasterPID93826 and existing workers/edits; let already running bounded source work settle, no arbitrary kill or new alternate execution route. Do not change permission modes, reset TCC, rewrite live binary signatures, or ask Operator to repeatedly click. Route any specific current prompt-triggering command/path you know back as evidence. Principal owns the host diagnosis and will return a concrete supported durable setup or unnecessary-access fix. No extra agent needed for this.
NEXT: Incorporate this priority in your durable report and source-owner coordination without creating more model processes. Existing replacement review and pending native plan are retained. We must prove routine repeated sessions can operate without recurring OS consent before calling this reliable.

OPERATOR ACTION: None.

ECHO: msg_3c3e453f-77c3-41c4-8ce2-464913958023

Published: https://github.com/rodriveracom/org-zeroemployeeorg/pull/676#issuecomment-5611682038
