# CI5: automatic PR qualification deferral — source increment

sow: zeo-rt-SOW-715

Evidence cutoff: **2026-10-25T17:43:45Z**. Root, existing Codex session `01a0ffc3-1300-7a00-b419-3ce1c331b012`.

The existing automatic path could start or consume full PR qualification while the PR workflow ran the heavy gate. Root authored the five already-issued files on `a696140aed28ea6aed182385ec0ee6910db8e97f`. PR workflow steps now contain only exact-head, isolation/secret assertions and whitespace checks. Full worker steps select push/manual events. Automatic lifecycle PR processing returns `DEFERRED` before the qualification processor, so matching manual/push success cannot grant automatic PR credit. Explicit owner requests and main processing retain their separate admission paths.

[Exact manifest](MANIFEST.json), [complete patch](CI5-unqualified.patch.txt), and all five full postimages are preserved here. The regression exercises three provider event labels with saved success, a deliberately unusable execution configuration, and no local effect files. **Authored, uncommitted and unqualified**: whitespace check EXIT0 only. Candidate parser, formatter, compiler and tests were not run because the author session has the strict-isolation instruction. No source PR, merge, live workflow activation or F11 unblock is claimed.

| Work item | Stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| CI5 source | Five-file patch authored | Exact base/postimage hashes in manifest | Independent review, admitted worker, full gate | Root / RuntimeReview / execution admission |
| F11 light route | Not operationally adopted | Existing parser/server metadata unknown; source now prepared | Parser/version + repo/event export, qualification, integration/activation | Root / Pomar / Architect |
| Dirty-source qualification | Proposed intake, not admitted | Architect15:04 agrees scope; Comic15:08 reports EXIT3 with no job | Bind profile, entrypoint, tool closure, bounds and deadline | Root; Scheduler/owning maintainers |

The source patch does not change provider credentials, live controls, signing, status contexts, repository rules or job admission. A manual provider event does not create execution authority. Next acceptance: exact-source independent review and binding of the permitted qualification route. The existing route deadline is **26 October12:00 UTC**; the **25 October18:00 UTC** F11 return is source progress plus exact residual cells, not a promised installed light route. Migration remains checkpointed at the prior verified result; no actor replacement, service restart or disruptive probe occurred in this cycle.
