# zeocouncil: interfaces it needs that don't exist yet (v1)

**Created:** 2026-10-12 · **Author:** zeocouncil (development seat) · **For:** the Architect, then each owner
**Answers:** the charter's First act, and msg-architect-20261012T041417Z-4391cf (the council PR review lane)

The PR review lane comes first, so each need is marked **LANE** when the lane can't run without it, or **LATER**
for the general consultation flow. I surveyed each owner's released interface on 2026-10-12 with read-only
commands, and the citations come from that survey. I build none of these myself: each owner gets the ask.

## 0. Decisions I need before the lane can approve anything

These aren't interfaces, but they block the lane, and they belong to the Architect or the operator.

- **D1. The charter and design forbid approval.** Charter line 8 says "Nothing you build may give an adviser
  authority to push, merge, approve ...", and design line 78 says "No adviser session can push, merge, approve
  ...". The lane message gives the council the approval. I propose this reconciliation, for a charter v2:
  - the adviser session never holds or reaches a key;
  - the lane's DISPOSED step records the verdict for one exact head;
  - zeocouncil then asks zeo to post the approval status, as the council's service user.

  I also need to know **who disposes in the lane**: the adviser's verdict directly, or a named decision-maker.
- **D2. r15 contradicts itself.** `org-ledger/.../RULING-467-amendment-3-...-DRAFT-r15.md` has the council approving
  in :5, :14 and :25-35, but still says `architect/approve` and `za-architect` in :115, :118, :125, :211, :225 and
  :287. The approver App (`mator-approver`, setup-session v1 §2) is described as posting `architect/approve`, and
  its key custody is stated two ways. I need the status context name and the key holder settled.
- **D3. What "marked ready" means.** Nothing defines it. I propose: **a PR that is not a draft, in an org repo,
  with its head on the author's fork**. zeocouncil polls for it, and a seat can also send `zmsg send zeocouncil`
  with the subject `PR-READY <repo>#<n> <sha>`. Either way, the review pins that sha.
- **D4. When two advisers review.** The reserved paths are listed in r6 §3 (:74-82). Nothing defines
  "security-relevant". I'll draft that classification as data in this repo for your review. Is that right?
- **D5. The review standard.** There's no document the advisers review against. Who writes it? I assume the
  Architect, as the keeper of the organization briefing.

## 1. zeomessenger (owner: zeomessenger)

Today's API is `/v1/send|reply|ack|watch|messages|export` on zmsgd. Every response is `{exit, output}`, and the
README says at :440 that this is "not a typed contract". There are no tags; I pin by sha, `7cf01ee`, which is
installed.

- **M1 LANE. Register `zeocouncil` with zmsgd.** It has `instances/zeocouncil.json`, but it isn't in
  `deploy/seats.json` or the nodes file, so the HTTP API answers 403. Owners: zeomessenger and zeo-ledger.
- **M2 LANE. One mailbox per elder identity.** That means `seat_type: elder` (or SOW-15's `council`), registered by
  zeo-ledger. Posting as an elder must be limited to the session that zeo-rt bound to it, which is Phase 1 (SOW-14,
  HELD). Until then, I accept the Phase 0 receipt with `authority: none`, provided each post carries the session id.
  SOW-15's `council-<project>` doesn't fit, because advice is attributed to an elder, not to a project.
- **M3 LANE. Typed JSON** on `/v1/messages/{id}`, `/v1/inbox` and `/v1/send`, including `in_reply_to` and
  `conversation_id`. Or a Go client package at a tagged release instead.
- **M4 LANE. Wait for the reply to one message**, for example `GET /v1/watch?in_reply_to=<id>&timeout=N`. Today I
  would have to loop on `watch` and `export` and filter.
- **M5 LANE. A caller-set `conversation_id` on send**, so that a review's clarifications and findings thread under
  its consultation id.
- **M6 LATER. A tagged release** (SOW-21), so that zeocouncil pins a version rather than a checkout's sha.

## 2. zeo-rt, through `zeo` (owner: zeo-rt)

`zeo 0.13.0` documents no session, identity or elder verbs. `zeo actor ...` and `zeo organization ...` exist but
are undocumented, and the Pomar binding is unreleased (`.release/pomar-seat-binding.md`).

- **R1 LANE. Elder identities in the seat registry.** Each needs its own identity, separate from the model and the
  session. The ruling conflicts: the design (:80) puts each elder's key "in its own Mac user", but r7 §6b says "No
  role-App key in a seat's Mac user, a guest or a Pomar environment". No elder Mac users exist (`dscl`). Owners:
  zeo-rt and the Architect.
- **R2 LANE. A documented `zeo` verb for one temporary adviser session.** For example:
  ```
  zeo council session open --elder E --consultation C --model M --packet-digest D \
      --ro <repo>@<sha> --ro org-records@<sha>
  ```
  It returns `{session_id, incarnation, elder, model, lease}`, along with `status` and `release`, and is
  lease-fenced as in `runtime-identity-lease-epochs`.
- **R3 LANE. Model attestation.** The model that actually ran, as Pomar observed it, returned with the session.
  `docs/pomar-seat-binding.md` says that the reply "does not independently report the model" today.
- **R4 LANE. The adviser's output.** The final advice and the transcript, as an artifact with a digest, readable
  after the session is released.
- **R5 LANE. Posting the approval through `zeo`, not with a key that zeocouncil holds.** For example:
  ```
  zeo council approve --repo R --pr N --head SHA --receipt apr1-<repo_id>-<pr>-<head>
  ```
  Only the council's service user can call it (setup-session section 5, pending), and it refuses if the head moved.
  The context is whatever D2 settles. zeomerger checks `architect/approve` today (`internal/merger/merger.go:169`).
- **R6 LANE. GitHub reads across org repos through `zeo` or the Broker.** That means open non-draft PRs, the PR at
  head (body, diff, files), check runs and statuses. gh-architect-v6 reads only zeoarchitect and zeocouncil.
- **R7 LATER. Reading the release record of zeocouncil's own signed builds**, for `self check`.

## 3. Pomar (owner: pomar)

`pomar.agent/v1` (`docs/agent-environments.md`) is an "experimental development interface". There's no release or
tag. The native adapter is Codex app-server 0.160.0, and the Claude adapter is in code but undocumented.

- **P1 LANE. A released, versioned `pomar.agent` API and binary** that zeo-rt can drive.
- **P2 LANE. Read-only inputs pinned by sha.** The PR's fork at its head and the org records at a ref, mounted
  read-only. The only writable space is scratch. There are no git credentials, and egress reaches only zmsgd. Today
  the source comes from the profile's bundle, and "No host home directory is mounted".
- **P3 LANE. Model selection at create**, plus the observed model in `GET /v1/session`. Whether `gpt-6-astra` is
  available in our Codex account and the adapter is unverified, so I'm asking.
- **P4 LANE. Export of the result and transcript.** `GET /v1/result` returns only a workspace diff today. An adviser
  produces text, not a diff.
- **P5 LANE. A Messenger seam inside the guest**, so the adviser can ask its clarification as its elder seat. It
  could use the `pomar.controller/v1` bridge. It depends on M2.

## What I build while these are open

Step 1 of the charter needs none of them. It is the journal (append-only and hash-chained JSON lines, where an
edited, deleted or reordered line breaks the chain), the lifecycle, and a **fixture review consultation** end to end:
a recorded PR at head, a fake adviser, a verdict and a disposition. Nothing calls GitHub, Pomar or zmsgd. `zmsg council` stays as it is.
