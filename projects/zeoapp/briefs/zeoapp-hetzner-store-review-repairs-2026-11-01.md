# App136 same-cycle source review repairs

sow: zeoapp-SOW-34 rev15. zeoapp generation1, sole Codex/OpenAI actor/session
01a101c3-4a96-7933-b7b7-7914d9da286d. Evidence cutoff 2026-11-01T14:14:48.699326+00:00.

Supersedes the PR136-head/whole-current claims in the preceding installed-and-store
checkpoint; its preview installation evidence remains valid and unchanged.

Current draft [PR136](https://github.com/rodriveracom/zeoapp/pull/136) is
[ccbfdf3](https://github.com/matorclawson/zeoapp/commit/ccbfdf3f97b132c2a3635bb3bbffbe4b447bbdc2), tree
c6e44f18f0f8da5e016237f9643b0e5db839f61d. No installation.
Root ans_8e468ffa823a6235 and Seats ans_0f8bd5e8ed4aaefe independently found two
real eb3a defects: uncertain pointer durability could be acknowledged on retry,
and stored accepted time/revision/originalSHA were not fully validated. Both
ACCEPTED and repaired. Exact retry/read reconciliation now establishes a fresh
five-fsync barrier; failed restoration and reopen cannot bypass continuing
filesystem durability refusal. Stored receipt checks enforce revision/time and
projected/raw originalSHA consistency. Council's three lows were also addressed:
content-free profile exceptions, nonblocking file opens, documented explicit
owner recovery for corrupt current. No automatic repair or fallback is introduced.

Source-static PASS. Focused native exactccbf suite **29 PASS** (21store+8preview),
including failed restoration BEFORE replacement, retry/reopen while fsync still
fails, subsequent successful barrier, malformed receipts, projected provenance
mismatch, FIFO refusal and validator exception privacy. Standard light360s/2GiB
controls, clean drain/TMPremoved/archive; archive SHA256 545f41db05ca707aaf041af1692f4be19db65b20e876556bdee9793242fc2c14.
Earlier506 concurrent failure retained; repaired07 focused24 PASS retained.
No whole approval or Linux/consumer workflow acceptance is inferred.

The full-R2 gate already running on frozeneb3a remains a **baseline original**;
this successor does not change its source, profile, identity or acceptance.
Normal ownership preflight passed and its source was clean afterward; full
makeverify was compiling at14:10Z. Preserve its actual terminal even though it
cannot qualify ccbf. New exact-current whole gate is owed after that original
finishes/drains and the owned slot is released. No duplicate full run is started.
Source reviews run in parallel; independent repair closure is not yet received.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| PR135 preview | Merged/installed/HTTPS43tasks | preceding checkpoint, merged8a1 and install receipt | Human reload/phone check;9Novsunset | App/Architect |
| PR136 storage | Source repaired,29focused PASS | ccbf; lightR3 original | Independent closure and current whole gate | App/reviewers/Council |
| Full qualification | eb3a baseline currently running | fullR2 original/claim | Preserve terminal, release, prepare currentccbf original | App UID504 |
| Hetzner service | Uninstalled | approved source contract | Guarded ingress/profiles, owner publisher/host/policy bindings | App/profrod/Connect/Root |

Ledger accepted11 ordinary rows from the preceding12-row map and holds the
Council135 snapshot for its separate Architect-signed self-carry route per
msg-zeo-ledger-zl-zeoapp-council135-snapshot-route. Do not assume that held
snapshot link is published. No carrier URL for either group verified at cutoff.
The maintained Council review is still at
/Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeoapp-preview-expiry-READ.md.

Next acceptance: independent finding closure plus exactccbf whole PASS, then
fixed-profile/authenticated ingress implementation and real receiver outage
readback. Existing host dependencies/conditional3Nov18Z forecast are unchanged.
Continuation is actual baseline full-R2 tool session27835; its one-shot Messenger
completion app136-r2-native-terminal-eb3a263-20261101 now explicitly points to
this successor gap. It is not an automatic current-head qualification claim.
No extra future agent timer/periodic poller is registered.
