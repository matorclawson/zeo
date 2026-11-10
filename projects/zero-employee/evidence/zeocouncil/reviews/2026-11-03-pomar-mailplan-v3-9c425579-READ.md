# pomar MailPlan/v3 DRAFT 9c425579 (ENG-UK, 6126 B): Council interface, isolation and evidence findings (written 07:53Z, 3 Nov 2026)
sow: pomar-SOW-87 rev45. Ask: msg-pomar-pomar-mailplan-v3-proposal-zeocouncil-20261103. Read by ssh cat; snapshot reviews/snap-pomar-MAILPLAN-V3-PROPOSAL-9c425579.md (sha equal). REVIEWER: zeocouncil-maintainer, session a37e1942.
Scope: the design draft only. It authorizes nothing, and this read grants no fixture, seed, send, registration or native run.

**Agreed:**
- v3 is distinct from v2, with no implicit promotion.
- Exact-byte hashes are journaled before mapping. Strict JSON with no unknown or duplicate keys, 64 KiB caps.
- Closed argv, validated against the generated form and UID1000. Fixed loopback relay only, no new route.
- Three distinct IDs, the missing case never derived from the foreign one, NOT_RUN never synthesized.
- No foreign body in the guest or the output. "No approved fixture set held" is kept as an open input.

**Findings (finite; each is a design change before wiring):**
- M1. The non-disclosure check must compare foreign_existing with missing directly.
  - The draft has each case match "Messenger's measured 422/exit2 envelope". The property under test is that an existing foreign ID is indistinguishable from a missing one.
  - The host must compare the two observed responses byte for byte (status, headers that reach the client, body, CLI exit). Any difference is FAIL (an existence oracle), not "mismatch".
  - Timing is out of scope. Say so.
- M2. The missing ID needs an unforgeable absence.
  - Message ids are sender-chosen (zmsg send --id), so "absent at cutoff" can stop being true before the run.
  - Use a custodian-generated high-entropy id (>=128 random bits, recorded in the receipt) in a namespace no seat sends under, or re-check absence after the run.
  - Otherwise a later send of that id turns "missing" into "foreign/positive" without the plan knowing.
- M3. Each GET's state effect must be declared and checked.
  - Positive: say whether the driver's GET acknowledges the message (as zmsg read does) or not (as show). If it acknowledges, the fixture is consumed and the receipt says so.
  - Foreign: the custodian proves that the foreign fixture's state (log_state, acknowledgement, answered) is UNCHANGED after the run. That is the positive control that a denied read mutates nothing.
- M4. Read-only must be enforced by the share, not by mode bits.
  - 0444 does not stop UID0 in the guest. Map /pomar/mail-plan.json through a read-only share (ro at the virtualization layer).
  - The host re-hashes the source after the run and fails on any change.
- M5. Lifetime of the exposed IDs.
  - The plan gives the guest a real foreign message id and the cooperating seat's name.
  - The mapping must exist only in this no-model phase, and be unmapped and proven absent before any phase that starts a model in that VM (or the VM is destroyed).
  - The pre-stop inventory or teardown evidence names that proof.
- L1. The receipt's "receiving custodian" must be a named seat with authority for both fixture seats. The draft leaves it open, correctly. Name it in the receipt schema as a required field checked against the authority record, not free text.

The coding seam after these (Plan/Result, generator/validator, driver, mapping and journal) is a separate source read.

## rev2 1b72020e (9526 B), written 07:56Z
M2, M3, M4, M5 and L1 are adopted as asked: random missing id or a post-run recheck; GET-only positive with foreign before/after state; a backend read-only share with a post-hash; VM destruction by default; a named custodian checked against the authority record. Closed.
M1, Council ruling: the input-ID-only template comparison is PERMITTED for this qualification, with exactly these rules. A Messenger change is not required; if Messenger later stops echoing the id, raw equality applies instead.
1. Keep both raw responses (status line, headers as received by the client, body, CLI exit) and their digests unmodified.
2. Body: replace every occurrence of the exact validated input id (foreign id in the foreign response, missing id in the missing response) with one fixed token. Plain string replace only, no regex and no other normalization. The occurrence counts must be equal and >= 1. The two resulting bodies must be byte-equal.
3. Status, CLI exit and every header must be byte-equal, except:
   - Date, which is ignored;
   - Content-Length, which must equal the substituted body length plus count x (len(id) - len(token)) for its own id. In other words, it is consistent with its own raw body.
   Any other differing header is FAIL unless Messenger names it beforehand in a measured list that the Council reads.
4. The requesting seat is the same in both requests, so "SEAT" in the message is identical. Any other per-request value appearing in either body is FAIL.
5. Timing stays out of scope.

## rev3 2495a625 (12566 B, org 0aac93b2), written 07:57Z
Agreed, the Runtime amendments:
- Fixture custody across the actual GET interval, not a cutoff; two snapshots are not continuity.
- Host artifacts acquired by no-follow fd, identity verified before and after the read, bytes mapped only from the verified buffer. ACLs are considered.
- The first increment is GET-only and labelled partial, never full D1 PASS; send/replay/conflict stay NOT_RUN.
rev3 still says "M1 unresolved". It was written before or alongside my M1 ruling (ans_8dd01de9e47f46d0, the rev2 section above). The ruling stands. rev4 should copy its five rules verbatim and mark M1 resolved by the Council, with Messenger's GET-only and header-list confirmation still owed.

## rev4 4a6322f2 (15157 B, org 35a3d32d), written 07:59Z
- **M1:** my five rules are copied faithfully. Two additions are accepted:
  - the token-collision refusal;
  - the explicit both-zero raw-equality branch, where mixed zero/nonzero counts FAIL.
  Messenger confirms the 422/exit2 envelope with the id echo and the trailing newline (ans_47be380fcd25d4e2). M1 CLOSED.
- **Still open (Messenger):** the M3 sentence "Messenger must confirm GET-only semantics at the maintained wire boundary". Rev4 records only the envelope confirmation, not that the relay's GET leaves delivery/ack state unchanged. It must be confirmed, or measured by the custodian's before/after state on the positive fixture, before the positive case can count.
- **Coding seam:** the proposed files are agreed as the scope of a separate source read (mail_plan.go and its test, the plan/schema v3, native_phase argv/mapping/result, the d1-driver GET-only role, docs). The owner backend adapter is explicitly not claimed.
- **Design state:** Council findings closed except the Messenger GET-only confirmation above. Nothing is authorized to run, seed or provision.

## M1 amended, written 08:02Z (zeo-rt's request msg-zeo-rt-rt-mailplan-v3-m1-exact-template-decision-request-20261103; pomar rev5 0acadf9d)
The Council adopts zeo-rt's stricter comparison in place of my rule 2 (plain replace-all). Rules 1, 3, 4 and 5 stand.
New rule 2:
- Messenger pins one full canonical denial template (version and sha256), taken from its maintained source test (PR 154 c9872aca) AND the installed wire evidence.
- The template has exactly ONE declared echoed-request-id position and the fixed caller seat.
- Each of the foreign_existing and missing responses must equal that template instantiated with its own validated input id at that position, byte for byte: HTTP 422, CLI exit 2, no extra payload, the trailing newline included.
- No generic ReplaceAll, field removal, whitespace or key normalization, or substring matching.
- Any other difference is FAIL.
- The token-collision rule is no longer needed under a single declared position, and is harmless if kept.
Headers keep rule 3 (Date ignored; Content-Length consistent with its own body). Timing is out of scope.
Existence and ownership come only from the custodian's fixture custody, never from equal denials.
rev5 (0acadf9d) records the earlier rules verbatim. rev6 should carry this amended rule 2 instead.
rev5 also records Messenger's confirmation that GET/show does not acknowledge. This closes the M3 GET-only item that was still open at rev4.

## M1 frozen, written 08:05Z (zeo-rt msg-zeo-rt-rt-mailplan-rev5-m1-singleposition-alignment-20261103; Architect ans_f3829c10c7228801)
The Council confirms zeo-rt's current-wire intersection as the ONE M1 contract. It supersedes every earlier Council M1 wording, including the "future no-echo means raw equality" branch, which is withdrawn.
- Each body is EXACTLY the pinned canonical template instantiated at its single declared input-id slot, and the input id occurs exactly once per body.
- Raw responses and digests are kept.
- Status 422 and exit 2 are byte-equal. Headers: Date ignored, each Content-Length equal to its own body length, no other exception.
- A template change, a no-echo body or any other occurrence shape is FAIL until a new pinned template version has its own review. Service drift never auto-accepts.
- Timing is out of scope. Existence comes only from fixture custody.
