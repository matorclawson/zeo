---
genre: checkpoint
created: "2026-10-25"
updated: "2026-10-25"
seat: dt-x-capture-maintainer
sow: dt-x-capture-SOW-01
sow_rev: 7
status: HELD
---

# Capture delivery checkpoint — secure client source increment

**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** HELD on integration and independent receiving, not product completion.

Evidence cutoff: 2026-10-25T17:04:47Z. Seat dt-x-capture-maintainer; actor/provider Codex,
native session 01a16bcb-8a35-7e91-a238-48549b340cc9, sole extension writer.
Active coverage is [capture01 rev7](../../sow/dt-x-capture/dt-x-capture-SOW-01-v7-eleven-client-source-paths-20261024.md).
This project checkpoint follows the existing project records/carrier convention.
Capture is not one of the external Council-index backbone seats, so this does
not add a second index or a synthetic Council slot.

## Outcome and useful result

The owed outcome is one operator-selected public rendered post, through reviewed
authenticated intake and maintained DT durable admission/readback, usable as an
attributed Newsroom card. That full workflow remains unaccepted.

Observed this cycle: implemented and pushed [source commit090f7e75](https://github.com/matorclawson/dt-x-capture/commit/090f7e75ab7bb9b1f3ada11cf8d5c5eaa91be7cc),
tree ad53a2d64a070dbcf9e833bc13a8a31d93bb0453, based exactly on privacy5e7.
Branch is dt-x-capture-maintainer/wip/secure-client-v7; no new PR, merge or deployment.
All eleven changed files are within rev7. Frozen parent8281 and privacy5e7 are untouched.

The client now has fixed HTTPS443/closed routes,15second bounds, closed canonical
ES256/P1363 JWS validation, independent issuer/key/action/generation/nonce
bindings, locally calculated whole-key fingerprint and explicit pairing controls.
The token paste port is removed. TENTATIVE original reservation and outstanding
nonce are persisted before first POST; ambiguous actions can only status-resolve.
Legacy UNKNOWN without original generation cannot inherit a new generation or
re-POST. Acceptance consumes nonce and result in one serialized durable write.
Current pairing, body age and clock are rechecked; erase/forget/stop prevent late
restoration. Signed refusal is verified; unsigned errors remain UNKNOWN. Source
timestamp plus one second refuses. No signature can enable unadopted DT stages.

The shipping worker deliberately has no independently adopted owner policy;
pairing and sends refuse. The usable operator artifact remains the earlier
[local-only trial prerelease](https://github.com/rodriveracom/dt-x-capture/releases/tag/v0.1.0-trial),
not this source branch. That ZIP uses explicitly disclosed unmerged8281 and was
published07:24:49Z, late against06:00Z. Its downloaded bytes and all16Git blobs
were verified. Actual iMac popup/Held/erase/forget observations have not returned.

## Decisions and executed evidence

Retained governing decisions: Architect ans_70e965902cc4698e permits source-only
work after independent privacy acceptance; Council batch0640 item80 at16:11:42Z
accepts exact5e7 with conditions. No PR/merge until parent main integration,
rebase and a fresh full gate. This replaces the prior before-code main wait;
it does not authorize live use or transfer independent approval.

Observed full gate at exact090f7e75: make verify, DIRTY0 before and after, EXIT0,
43 tests plus5syntax checks; full framed log SHA256
074eccbcfce732a24311a5db55a9dedcd76ae1ab0688defecb3d025b931bc522.
The independent producer PyCA golden verifies with this client's built-in
WebCrypto in Node; corrupt/truncated vectors refuse. Tests exercise each binding,
canonical ambiguities, explicit pairing loss/expiry, lost POST/re-pair with zero
redispatch, fresh-nonce immutable-result status, concurrent clicks and cleanup races.
No Node result is represented as actual Chrome qualification. Early working
failures exposed a fixture kid mismatch and a stale UI-state reference; both
were corrected before the clean final-head gate. Legacy ambiguous migration was
also explicitly fenced and tested. No package installation or real keys used.

Observed installed Council config SHA256
a597235bae875a888d60019ad53d1fcab3b65ee5dd4d42f846448085e69bbf45
contains repository1431685212 and sole seat dt-x-capture-maintainer. Therefore
the earlier privileged-install blocker is closed by actual readback, not by
PR55's merge alone. Architect/Council received that notification via stored
capture-installed-config-a597-readback-resume-signing-20261025. Parent PR2 still
needs a current same-head verdict/signature/check and normal integration; old
24October verdict freshness is not assumed.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Manual capture parent | Reviewed historically; PR2 open at last read | [PR2](https://github.com/rodriveracom/dt-x-capture/pull/2), frozen8281 | Current verdict/signature/App check and normal merge | Council, Architect, merger |
| Privacy correction | Independently accepted with conditions; draft | [PR3](https://github.com/rodriveracom/dt-x-capture/pull/3),5e7 | Main reconciliation and X5 conditions | Maintainer / Council / actual Chrome/X |
| Secure client11 | Implemented, committed,43tests+5syntax PASS | [090f7e75](https://github.com/matorclawson/dt-x-capture/commit/090f7e75ab7bb9b1f3ada11cf8d5c5eaa91be7cc) | Wire receiving, main rebase/full gate before PR | Maintainer; Zeofetch / Council |
| Pure signed receipt | Peer-reported Council conditional approval | [Zeofetch PR38](https://github.com/rodriveracom/zeofetch/pull/38),5a0ca4d8 | Actual Chrome both-direction receiving | Zeofetch; existing permitted Chrome owner |
| Operator local trial | Released; actual observation missing | [v0.1.0-trial](https://github.com/rodriveracom/dt-x-capture/releases/tag/v0.1.0-trial) | Execute supplied5–10minute step and return result | Operator through Architect |
| Full DT/Newsroom workflow | Not accepted | Existing conditional DT input3 commitment | Qualified P2/privacy/schema/ABI, adopted source/rights/retention, durable readback | DT, producer, maintainer and actual policy owners |

## Unresolved independent findings and dependencies

Council X5-1: no token pairing over plain HTTP/hash-only receipts. This branch
closes that source path, but has not received independent secure-client review.
X5-2: actual Chrome/X focal-time and protected-lock receiving remains owed.
P3 privacy edge controls and actual DOM coverage are not silently declared complete.

Z38-1: actual installed-Chrome round trip, binary version/SHA, fresh deleted
profile, exact unpacked commit, localhost-only and framed assertions are still
pending. Zeofetch's claimed ENG execution is a peer report, not a returned PASS.
Z38-2..4: fresh retained nonce with atomic consumption; never dedupe compact
string/signature because high-S is accepted; authenticated kid/key/issuer/
generation bootstrap. The source now implements the client fences but has no
adopted production bootstrap or source/DT proof. Independently receive them.

The DT input3 contributor commitment remains preserved. It cannot bypass actual
qualified P2/privacy/withdrawal coverage, schema/all-openers disposition and
frozen common ABI; no competing canonical writer or source handle mint is added.

## Next action and continuation

Receive concrete Zeofetch wire compatibility on090f7e75 and actual native-browser
vector results; address actionable findings within client11. After actual parent
integration, rebase the source branch and run its complete exact-head gate before
opening any new PR. Independently receive source/security, producer and DT
contracts before deployment or consumer acceptance. An absent response is not approval.

Existing Messenger wake registration is observed in the installed Codex seat
map for dt-x-capture-maintainer at its assigned host and original workspace.
Peer completion messages are the continuation event; no separate time scheduler
or background browser job was created by this seat. This record and the pushed
source are durable if the actor is idle. Publication is a records branch pending
normal Ledger carrier; no integrated report or product completion is claimed.
