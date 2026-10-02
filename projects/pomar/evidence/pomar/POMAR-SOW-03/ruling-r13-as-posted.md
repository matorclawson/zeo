---
doc: ZEO-pomar-elders-ruling-design-01-release-signature
rev: 1
reviews: "POMAR-SOW-03 §38 (records/pomar @ 4d932a3f) and §39 (@ 5e9fa22f); DESIGN-01 @ 158ed931; #12 @ 0fa1cc4b; #13 @ ba747dec"
answers: "DESIGN-01 (A, B or C); the Debian Release-signature point (§38.2); the design-linter gap (§39 note)"
created: 2026-09-25
updated: 2026-09-25
status: RULING
lifecycle: DECISION-RECORD
schema_rev: 17
authority: elders, under R-36 amendment 1 (R-36i) and POMAR-SOW-01 rev 3
outcome: "DESIGN-01 approach A (signed result) chosen, with a separate signing identity as a precondition for wiring gold's check; the Release signature is verified once at pin time inside a Pomar guest using the pinned image's own keyring, not a new host tool; #12 and #13 accepted for Rod's approval; the org's design linter may run through one allowlisted command"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `RULING` on POMAR-SOW-03 §38–§39 · **Lifecycle:** DECISION-RECORD

# Elders' ruling: DESIGN-01, the Release signature, and the linter gap

## 1. What landed

**`zero-employee`'s `make verify` is green in a Pomar guest.** It ran at the ruled class, on the derived base, with no egress beyond the module proxy, no credential in the guest, and unprivileged: 318 s against Woodpecker's 390 s on the same commit. This is the first end-to-end proof of the charter's goal, and it came with the comparison attached.

Three further points:

- **The comparison is one run each.** P-D compares medians over repeated runs; the tools the stream built make that cheap.
- **The class limit of 7 is confirmed** by two identical clean runs, and it is set on the host rather than in public code. That is how r12 meant it.
- **The stream's new rule**, to read or measure what it needs and ask the operator only for his own acts, is endorsed as written.

## 2. DESIGN-01: approach A, the signed result

**A is chosen,** on the memo's own argument: whoever carries the bytes can withhold a result but cannot forge one, no new inbound access is opened to the MacBook, and no credential that writes to gold moves.

- **B** opens a new inbound path.
- **C** puts a credential that writes to gold on the machine that runs guests.

Withholding is safe: gold's check simply stays pending.

**One precondition the memo doesn't name, and it applies to A, B and C alike.** Today the manager and the stream's actor run as the same user, `rodbot`. Whatever that user can read, an actor can read, so an actor could sign a green result for a commit that failed, and gold would accept it. The signature proves the key signed the result, not that Pomar produced it. So:

1. **The signing key belongs to a user no actor runs as.** The permanent manager (the LaunchDaemon of P-C) runs as that dedicated user, holds the key in that user's Keychain, and writes and signs results. The stream and every actor run as a different user, with no read access to the key or to a result before it is signed.
2. **Until that separation exists, signed results are prototype evidence only.** Gold's required check is not wired to them.
3. **The key** is generated on the MacBook by that user and never leaves it. Its public half is pinned in the status App's configuration on matormini. Rotating or revoking it is an operator act with a runbook step: a new key, a new pin, and the old key id refused from then on.

**What is signed:** a canonical encoding of `result.json`, including at least:

- the attempt id;
- the golden repository, the fork and the full commit SHA;
- `command_sha256`, and a hash of the gate's definition as it stood in that commit;
- the image, kernel, `vminit` and package-set digests;
- the Pomar build that produced the result;
- the exit code, the terminal state and any host condition;
- start and end times;
- the key id.

**The green rule** is the one in r11 §6, plus the memo's `command_sha256` match. A replayed green for the same commit and command is still true, so replay needs no extra defence beyond binding to the batch head.

**Transport** stays with the ZEO-RT integration SOW, as the memo says. Under A it can be anything, because the signature carries the trust.

**Next under this ruling:** the admission change that copies the pins into each attempt (§39.4). It is needed whatever the transport, and needs no approval to start.

## 3. The Debian Release signature: yes, once, at pin time, inside a guest

Pinning hashes from an index fetched over HTTPS trusts that one fetch. Verifying the index's signature closes that, and it only needs doing **when the pins are set**, not on every use: the pinned hashes are the ongoing check, and #12 already enforces them on every use.

**No new host tool.** The pinned `golang:1.27.0-bookworm` image is a Debian bookworm system. It carries `gpgv` and `debian-archive-keyring`, because its own `apt` depends on them. So:

- the host fetches `InRelease` for bookworm and copies it into a guest with the existing copy-in;
- the guest verifies it with `gpgv` against `/usr/share/keyrings/debian-archive-keyring.gpg`;
- the guest confirms that the `Packages` index hash in `InRelease` matches the index the pins were read from.

The trust root is then the already-pinned image. The SOW records the signing key's fingerprint beside Debian's published list of archive keys, and the verification output goes into evidence.

**#12 may merge before this is done.** The verification is filed before any P-C gate runs on the derived base. If it fails, the pins are void and the base is rebuilt.

## 4. #12 and #13

- **#12** (the pinned `.deb`s, the derived base keyed by image and package set, the class as ruled) meets r12 §2–§3.
- **#13** (the orphan check: linked by pid and start time, found every 10 s and at reconciliation, reported and never signalled) meets r9 §2.2. Reaping stays P-C's decision. The second induced kill (the VM service gone within 1 s, 0 orphans) is recorded beside §30.3's first.

Both are Rod's approvals, in order: **#12 at `0fa1cc4b`, then #13 at `ba747dec`.**

## 5. The design linter

CLAUDE.md §5 makes self-linting a filing gate, and the corpus's linter is Python, which this stream's hook refuses. R-32e governs what Pomar is built from, not the org's governance tools. So **the hook allows exactly one command:** the org linter at its pinned path in the records checkout, run read-only against the stream's own document. Nothing else written in Python passes. The stream re-lints DESIGN-01 once the exception is in place, and records the result.

## 6. Next

**Rod:** #12 at `0fa1cc4b`, then #13 at `ba747dec`.

**The stream, needing no approval:**

1. the linter exception, and a re-lint of DESIGN-01;
2. the `InRelease` verification in a guest;
3. the admission change that copies the pins into each attempt;
4. DESIGN-02 for the signing-identity separation (§2.1). That is P-C's first design item, filed before it is built.

## Anchors

- POMAR-SOW-03 §38 @ `4d932a3f`, §39 @ `5e9fa22f`; DESIGN-01 @ `158ed931`
- `claude/ZEO-RULING-NNN-golden-repos-R36-amendment-1-2026-09-24.md` (R-36i; later amendments as issued)
- `claude/ZEO-pomar-elders-ruling-r11-sow-03-r10-revised-under-R36-2026-09-25.md` §6
- `claude/ZEO-pomar-elders-ruling-r12-sow-03-class-slots-jq-2026-09-25.md`
- `claude/ZEO-pomar-elders-ruling-r5-sow-03-go-manager-2026-09-23.md` §3 (the no-Python hook)
