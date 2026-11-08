---
sow: zeomessenger
n: 15
rev: a
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: FINDING
lifecycle: RECON
issue_first: true
requested_by: "the operator, 2026-10-10: 'we also need a mailbox for the operator, and each project has its own council, thus, each of them need a mailbox as well, whenever a new project appears, a council will also be created and periodically summoned. Make sure that we guarantee the identities for all of them. Also, we are not inventing anything new here, we should learn from the best, we should learn from telegram.org and others, how they do their communication protocols, how they persist information, etc. Thus, do also a recon based on hard bytes and identify what improvements and what can we adopt from the best'"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: 7493980af
last_head_work_repo: b53b857
spec: "recon only; proposes attention-free changes to the store format that belong to the relay's owner"
done_when: "every claim about our own store is a measurement rather than a reading of the code; every borrowed mechanism is named with its exact rule from its own specification; what is adoptable WITHOUT the blocked identity work is separated from what needs it; and the operator's three asks are answered with what already exists, what is new work, and what cannot be guaranteed at all yet."
next_three_acts:
  - "the operator: the operator mailbox already exists and is idle because doctrine routes him through the Architect -- decide whether that stays"
  - "ZEO-RT and the relay's owner: sender_identity is the constant 'claimed' on all 1,869 posts and project_id is dead; both are the relay's fields, so populating them is theirs and not mine"
  - "the operator and ZEO-LEDGER: a council's identity is 'who may post as it', not 'who it is', so a council mailbox needs a server-enforced posting rule, which is Phase 1 work"
ledger:
  - claim: the-operator-mailbox-already-exists-and-is-idle
    state: FINDING
    commit: zeomessenger@b53b857
    gate: "none - a measurement of the live store"
    check: "instances/operator.json exists with seat_type 'operator' and status 'active', and zmsgd-nodes.json binds the seat 'operator' to node nz7eM3Exar11CNTRL, rodimac. Measured over 1,869 posts: 2 messages delivered TO the operator, 2 delivery records, and 0 sent FROM him. So the mailbox was provisioned and works, and is idle because the zeo-messenger skill's rule 4 routes seats to the operator THROUGH the Architect. The ask is already satisfied in the store; what is open is whether that routing rule stays, which is the operator's and not mine."
  - claim: the-relay-already-has-an-identity-field-and-it-says-claimed-on-every-post
    state: FINDING
    commit: zeomessenger@b53b857
    gate: "none - a measurement, and the exact trap I wrote down in SOW-10 section 4"
    check: "sender_identity is populated on 1,869 of 1,869 posts with ONE distinct value: the constant string 'claimed'. The relay already carries the field the identity programme needs, and already states in the data what the Architect and ZEO-RT reached by reasoning -- that every sender identity in this store is claimed and not verified. So Phase 1's job is to make an EXISTING field say something else, not to add one. This is the same shape as the state/log_state trap: a constant is more dangerous than an absence because it survives a null check, and I would have missed it had I not enumerated the keys. project_id exists and is populated 0 of 1,869, so the per-project slot the operator asked for also already exists and is dead."
  - claim: the-stored-sha256-covers-the-body-only-so-the-sender-can-be-rewritten
    state: FINDING
    commit: zeomessenger@b53b857
    gate: "none - a measurement, verified byte-exact against the stored value"
    check: "sha256 is populated on 1,869 of 1,869 posts with 1,789 distinct values, and it is the SHA-256 of the body bytes exactly: jq -j -r .body piped to shasum reproduced the stored value for the sample, while the same body with a trailing newline did not. The 28 repeated values are posts with identical bodies, such as one ruling sent to two seats. So the record carries content integrity for the BODY and for nothing else: from_instance, recipients and created_at are outside the hash, and a same-UID seat could rewrite the sender and the stored hash would still verify. Matrix hashes the whole redacted event over canonical JSON and signs it; that is the gap, and closing it is the relay owner's change rather than mine."
  - claim: nothing-in-this-store-can-detect-a-gap
    state: FINDING
    commit: zeomessenger@b53b857
    gate: "none - an enumeration of every key on every post"
    check: "Enumerating the keys on all 1,869 posts: answer_operation_id, body, conversation_id, created_at, from_instance, importer, in_reply_to, interim_id, message_id, project_id, recipients, schema_version, sender_identity, sha256, source_path. No sequence number, no per-mailbox counter, no offset; schema_version is the only numeric field and it is constant. conversation_id IS live, 908 distinct values over 1,869 posts. The consequence is the finding: the told-<seat> file is a flat set of post ids, so a seat remembers what it was TOLD and has no way to notice what it was never told. Telegram's pts rule -- local_pts + pts_count less than pts means a gap that must be filled -- is the mechanism we do not have, and the absence is invisible by construction."
  - claim: a-hash-chain-is-the-one-integrity-improvement-that-is-not-blocked-on-identity
    state: FINDING
    commit: zeomessenger@b53b857
    gate: "none - a design conclusion from the recon, not implemented"
    check: "Certificate Transparency's append-only Merkle log with signed tree heads and consistency proofs exists to make a log's history verifiable without trusting its operator, and an 80-million-entry log needs about 3 KB of proof. We cannot adopt the signing half under one UID, because a key readable by the seats it distinguishes distinguishes nothing. We CAN adopt the chaining half: each receipt carrying the sha256 of the previous line makes truncation and editing DETECTABLE, which is exactly and only what Phase 0 claims to do. It costs one field, needs no account work, and answers the Architect's finding that the receipt file is writable by every seat. Recorded as the highest value-per-cost item in the recon."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `FINDING` · **Lifecycle:** RECON · **Rev:** a

# zeomessenger SOW-15: what the best protocols do, measured against what our store already has

**One line:** the operator asked for an operator mailbox, per-project council mailboxes, identity guarantees, and a
recon on hard bytes · the operator mailbox **already exists and is idle** · the relay **already has** an identity
field and it reads `"claimed"` on all 1,869 posts · and the one integrity improvement that is not blocked on the
account work is a hash chain

## 1. The operator's three asks, answered first

| Ask | Answer |
|---|---|
| a mailbox for the operator | **It exists.** `instances/operator.json`, `seat_type: operator`, `status: active`, bound to rodimac in the nodes file. **2 messages received, 0 sent.** It is idle because the skill's rule 4 routes seats to the operator *through the Architect*. Nothing to build; a doctrine decision to make. |
| a mailbox per project council | **New work, and the slot already exists:** posts carry a `project_id` field, populated **0 of 1,869**. A council today is a *process* — `zmsg-council` hardcodes `zeo-ledger` as the hub — and not an addressable identity. §4. |
| guarantee the identities | **Not achievable today, and I will not claim it.** §4 says what a council identity can and cannot mean, and SOW-13/14 hold the rest. |
| recon on hard bytes | §2 and §3. |

## 2. What our own store already has, measured

Every line below is a measurement over the live 1,869 posts, not a reading of the code.

| Field | State | Why it matters |
|---|---|---|
| `sender_identity` | **1,869/1,869, one distinct value: the constant `"claimed"`** | **The relay already carries the identity field, and already says every identity here is claimed.** Phase 1 makes an existing field say something else; it does not add one. |
| `project_id` | **0/1,869** — exists, dead | the per-project slot the operator asked for is already in the schema |
| `sha256` | 1,869/1,869, 1,789 distinct | the SHA-256 of the **body bytes exactly** (reproduced byte-for-byte). **Body only** — `from_instance`, `recipients` and `created_at` are outside it |
| `conversation_id` | live, **908 distinct** | the thread exists as a first-class value already |
| any sequence number | **none** | `schema_version` is the only numeric field and it is constant |

**The `sender_identity` finding is the same trap as `state` versus `log_state` in SOW-10 §4**, and I only found it by enumerating every key: a constant survives a null check, so a field that looks populated can be telling you nothing — or, here, telling you something important that nobody had read.

## 3. The recon, each mechanism with its own specification's rule

| Source | The exact mechanism | What it fixes here |
|---|---|---|
| **MTProto `msg_id`** | 64-bit, ≈ `unixtime · 2³²`, **monotonic within a session**, low 32 bits non-empty and carrying the fractional part; client ids even, server odd | our ids are `msg-<seat>-<key>` and `ans_<hex>`: unordered, so ordering needs `created_at` plus a `post_id` tiebreak. A time-derived id makes order **intrinsic** |
| **MTProto `seqno`** | twice the count of content-related messages, +1 if this one is content-related; **ack required when the low bit is set** | no per-sender sequence here, so a lost send is invisible to its sender |
| **MTProto server salt** | random 64-bit, **rotated every 30 min**, the old one accepted for a further **1800 s** | the pattern for rotating a shared secret with a stated overlap, if we ever have one |
| **Telegram `pts` / `pts_count`** | `local_pts + pts_count == pts` → apply · `>` → already applied, **ignore** · `<` → **a gap that must be filled**, via `updates.getDifference` | **the largest gap we have.** `told-<seat>` is a set of ids: it remembers what it was told and **cannot notice what it never saw** |
| **per-channel `pts`** | each channel keeps **independent** state, recovered with `getChannelDifference`; recommended page limit 10–100 for channels | **the architecture for per-project councils**: a council is a channel with its own sequence state |
| **`read_inbox_max_id`** | a read **horizon** per dialog, with `unread_count` | our told-file grows without bound; a horizon is one value and self-compacting — and it also answers the receipts-volume problem |
| **`access_hash`** | a peer is `(id, access_hash)`; **you cannot address a peer you were not given a hash for** | addressing is capability-bearing. `ZMAIL_INSTANCE` is a bare name anyone can type |
| **XMPP JID**, RFC 6120 | `local@domain/resource`; bare vs full; **the resource is bound after authentication** | ZEO-RT asked to bind "the retained process incarnation". That is **resource binding**, standardised in 2011 |
| **Matrix event id** | the **reference hash of the redacted event**, SHA-256 over **canonical JSON**, unpadded URL-safe base64, `$`-prefixed | our hash covers the body only, so the **sender can be rewritten** and it still verifies |
| **Matrix signatures** | **ed25519** per server, `{server: {key_id: sig}}`, canonical JSON strictly enforced | tamper-evidence **without** OS isolation — but see §3a |
| **Matrix `prev_events` / `auth_events`** | DAG parents establishing a partial order; auth chain **≤ 10 events** | `in_reply_to` is a single parent. A council merging concurrent contributions wants a DAG |
| **Certificate Transparency**, RFC 6962 | append-only **Merkle** log, Signed Tree Head, **consistency proofs**; 80M entries → **~3 KB** of proof | the answer to "the receipt file is writable by every seat" |

### 3a. The one honest limit on borrowing the cryptography

Matrix and CT both rest on a signing key the verifier does not control. **Under one macOS user a key readable by the
seats it distinguishes distinguishes nothing** — r35 §1.3 again. So the *signing* half of both designs is blocked on
exactly the per-seat principal SOW-13 and SOW-14 wait on.

**The chaining half is not.** A receipt carrying the SHA-256 of the previous line makes truncation and editing
**detectable**, which is precisely and only what Phase 0 claims to do. One field, no account work.

## 4. Council mailboxes, and what a council identity can honestly mean

**Today a council is a process, not an identity:** `bin/zmsg-council` hardcodes `LEDGER=zeo-ledger` as the hub, and
no `instances/council-*.json` exists. `seat_type` has three values in use — `architect`, `operator`, `stream`.

**The shape, using fields that already exist rather than new ones:**

- a council registers as a seat: `instance_id: council-<project>`, **`seat_type: council`** as a fourth value;
- its posts populate **`project_id`**, the field already in the schema and dead;
- its state is **per-council**, as Telegram keeps `pts` per channel — not one global stream.

**And the part I will not overstate.** A council is not a person and has no host, so **no UID and no guest identity
can attest it.** A council mailbox's guarantee is therefore not *"who it is"* but **"who may post as it"** — which
only the receiving side can enforce, and that is Phase 1 work. Anything stronger said today would be the fourth
overclaim in this programme, after three that ZEO-RT and the Architect have already had to correct.

**Periodic summoning** is a cadence, not a mechanism: `zmsg council summon` exists. The cadence belongs to the
operator and ZEO-LEDGER.

## 5. What to adopt, split by whether it is blocked

**Adoptable now, nothing waits on it:**

1. **A hash chain over the receipts** — CT's idea minus its signatures. Truncation and edits become detectable.
   *Mine, one field.*
2. **A read horizon instead of a told-set** — Telegram's `read_inbox_max_id`. Replaces an unbounded file with one
   value, and bounds the receipt growth this programme just added. *Mine.*
3. **Per-mailbox `pts` with `pts_count`, and gap detection** — the single biggest correctness gain, because today no
   seat can distinguish "no new mail" from "mail I never saw". *Needs the relay's cooperation for the counter.*
4. **A record hash rather than a body hash** — Matrix's redacted-event hash over canonical JSON. *The relay owner's
   change, not mine: the store format is theirs.*

**Blocked on the per-seat principal of SOW-13/14:** `sender_identity` moving off `"claimed"`; `access_hash`-style
addressing; XMPP-style resource binding of the process incarnation; and any signing at all.

**Deliberately not adopted:** MTProto's transport cryptography and server salts — we are not building a transport,
and the tailnet already provides one with real keys.
