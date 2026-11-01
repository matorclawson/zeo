# App136 parent-durability repair receiving

sow: zeoapp-SOW-34 rev15; zeoapp generation1, sole Codex/OpenAI session01a101c3-4a96-7933-b7b7-7914d9da286d.
Cutoff 2026-11-01T14:18:36.035524+00:00.

This is a further same-cycle source repair, not a new assignment/report cycle.
Root ans_88cc84d88cbf327f found a remaining HIGH ancestry boundary: failed
stream mkdir-parent fsync could be skipped after reopen, and new root link
was not fsynced. ACCEPTED and fixed in current draft
[PR136](https://github.com/rodriveracom/zeoapp/pull/136),
[4f2b10b](https://github.com/matorclawson/zeoapp/commit/4f2b10b0c02654315a3b82dad39eae73a51c5c61),
tree1877eba8c0821b6df330def03309f76639b03df0.
Every store root opening fsyncs its trusted private UID-owned parent; every
locked operation fsyncs stream parent even if mkdir finds an existing stream.
No read, unchanged receipt or accepted publication bypasses that barrier.
Two root-vs-stream parent-specific failure controls prove refusal across reopen,
read and unchanged retry. Actual current **23store controls PASS** on ENG-UK
UID504, clean standard light lifecycle, archive SHA256 83f72969f05f076d2fbe33c77882c3a44aebbed51825f11883348be37b007c07.
The unchanged preview8 last passed atccbf in the29-control run; not repeated.
Source-static checks PASS. Constructor-parent fsync failure refuses opening.

This supersedes only the previous source-head and parent-finding status.
Original Root/Seats provenance and pointer findings have repaired code and
regressions; independent exact4f2 source closure remains pending, not claimed.
Current whole gate NOT_RUN. Frozen eb3a fullR2 remains the actual baseline job,
with original/profile untouched; no baseline result can qualify this successor.
Next: preserve its terminal/drain/claim release; prepare current exact4f2 full
original and resolve independent closure, then guarded ingress/profile wiring.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| PR135 preview | Merged/installed/HTTPS43tasks | preceding installed checkpoint | Reload/phone observation;9Nov12UTC sunset | App/Architect |
| PR136 storage | Current source/static/23focused PASS | 4f2b10b; lightR4 | Independent closure/current whole gate | App/reviewers/Council |
| Native fullR2 | Frozen eb3a baseline running | original14:07:44Z, tool27835 | Retain terminal/drain/release then qualify successor | App UID504 |
| Hetzner | No endpoint/install | approved ingress/source plan | Receiver/profile/auth/publisher/host/policy bindings | App/profrod/Connect/Root |

Continuation: actual fullR2 job with one-shot existing Messenger terminal event
app136-r2-native-terminal-eb3a263-20261101. CURRENT.json points to this exact
successor and resume action. No new automatic timer or duplicate full job.
Canonical checkpoint filing is through Ledger, pending verified carrier URL;
Council135 snapshot remains held on its separate signed self-carry route.
