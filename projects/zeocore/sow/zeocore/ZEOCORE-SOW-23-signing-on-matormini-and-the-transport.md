---
sow: zeocore
n: 23
rev: a
supersedes: ZEOCORE-SOW-22-sign-and-verify-built-first-signing-host-as-configuration.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-11
updated: 2026-10-11
requested_by: "the Architect, msg-architect-signing-decisions-20261010, relaying the operator's decisions of about 22:05Z on 2026-10-10: keep the ruling draft's section 7 item 4 transition; sign on matormini only, with no second copy of the key; the transport from a build host to matormini is part of the step"
cites: "ZEOCORE-SOW-22 (org #829); zeocore #104 (the step, at e8d1257f); zmaild (/Volumes/ZeoWork/zeo-mailbox/src/zmaild/main.go: tailnet-only listener, caller identity from tailscale whois)"
status: RULING-REQUESTED
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 5   # (1) the Architect approves §3's admission rule; (2) zeocore #104 merges; (3) the request and response packs built; (4) the tailnet service built under §3; (5) one Pomar executable signed on matormini and verified on eng-uk-0006
next_three_acts: ["get the Architect's answer on §3 and §5", "build the content-addressed request and response packs, which no answer changes", "build the tailnet service once §3 is approved"]
done_when: "an executable built on eng-uk-0006 is admitted, signed on matormini, returned, and verified on eng-uk-0006, and every refusal in §4 has a fixture"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow23
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow23-signing-transport
last_host: matormini
last_head_sow_repo: 683a65c24
last_head_work_repo: e8d1257f
open_questions:
  - id: zeocore#20#linux-executable-signature
    q: "which executable signature format and verifier binding qualifies a Linux (ELF) artifact; carried unchanged from SOW-20"
    status: OPEN
  - id: zeocore#23#signing-admission
    q: "is §3's admission rule the right authority for an unattended signature: a manifest read from GitHub at a commit reachable from the owner repo's default branch, plus a reviewed node-to-product allowlist?"
    status: OPEN
---

# ZEOCORE-SOW-23: signing on matormini, and the transport to it

This file supersedes ZEOCORE-SOW-22 and changes no existing file. Everything in SOW-19 to SOW-22 stands, except where noted below.

## 1. The operator's decisions (about 22:05Z, 2026-10-10, relayed by the Architect)

- **The hand-signed transition is kept** (ruling draft section 7 item 4). Until this step ships, a release may be installed as a named, expiring transition if it was signed by hand with the right identity and verified the same way. "Verified the same way" means the designated requirement names both the identifier and the certificate, never a bare cdhash. The release is re-signed through the step afterwards. The step does not implement this transition.
- **The signing host is matormini only.** The ZEO Runtime key stays in rodbot's login keychain there, and no second copy of it is made. This closes `zeocore#22#signing-host`. Configuration names it as `ZEOCORE_SIGNING_HOST=mac-mini`, as `hostname -s` prints it there.
- **The transport is part of the step.** Artifacts built elsewhere, such as Pomar's on eng-uk-0006, are sent to matormini, signed, and returned.

## 2. The transport

The transport follows zmaild's established pattern, rather than adding a new kind of route:

- **The service:** `zeocore release serve` runs on matormini. It listens only on its tailnet `100.x` address and is never funnelled.
- **Caller identity:** the caller's tailnet node, taken from `tailscale whois` on the connection's peer address. It is never taken from anything the caller sends.
- **The request** is one content-addressed pack, for example `POST /v1/sign` with a tar body. It holds a `request.json` (`product`, `repo`, `commit`, `manifest_path`) and the files the manifest's `signing` section lists. Its sha256 is its request id, and the same pack is idempotent.
- **The response** is a pack of the signed candidates plus their sign and verify receipts. The build host then runs `zeocore release verify` itself, because verify is read-only and runs anywhere. A release counts as signed only when that verify passes on the receiving host.
- **States:** a locked keychain answers `waiting` (exit 11), and the request is kept for the same request id. A lost answer is reconciled with `GET /v1/sign/<request id>`, never by signing again.

## 3. Admission: what authorises an unattended signature (ruling requested)

Anything signed here can run as an org executable, so a pack is admitted only if all of these hold, and all are checked before any signer is used:

1. **The caller's node is allowed for the product.** A reviewed allowlist in zeocore maps nodes to products. Its first proposed entry: `eng-uk-0006` may request `pomar`.
2. **The manifest is reviewed.** matormini reads `manifest_path` from GitHub at `repo@commit` itself. The file must be byte-identical to the manifest in the pack, and `commit` must be reachable from the repo's default branch: merged through a PR, so reviewed. The repo comes from the same allowlist, never from the request.
3. **Every file in the pack matches the manifest's sha256.** An unlisted file is refused.
4. **Every binding passes the step's own checks** (SOW-20 §4 and SOW-21 §2).

**This proves that the manifest was reviewed. It does not prove that the bytes were built from that source:** the build host is trusted for its build. Reproducible-build evidence (SOW-14 stage 2) would close that gap, and is not assumed here.

## 4. The transport's own refusals

| Case | Outcome |
|---|---|
| the caller's node is unknown, or not allowed for the product | refused: `caller_unadmitted` |
| the manifest at `repo@commit` differs from the pack's, or the commit isn't merged | refused: `manifest_unreviewed` |
| GitHub can't be read | held: `review_unreadable`, never assumed |
| a file is missing from the pack, unlisted, or has a different digest | refused: `input_mismatch` |
| the pack is malformed, too large, or has a path that escapes it | invalid: `request_invalid` |
| a request id that is already settled | the same answer again; never a second signature |

## 5. Questions for the Architect

- **§3 as the admission rule** (`zeocore#23#signing-admission`).
- **The pack size limit:** I propose 512 MiB per request.
- **The service runs only on demand,** while a seat is present. Unattended signing (a dedicated keychain or a no-auto-lock setting) stays the operator's separate decision (SOW-19 §4), and nothing here assumes it.

## 6. Status

2026-10-11: filed on the operator's decisions. The step is zeocore #104, under review. The packs are built next, because no answer above changes them. The service waits for §3.
