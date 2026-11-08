---
sow: zeomessenger
n: 18
rev: e
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "the operator, 2026-10-10: 'then it makes sense to expand the reckon and study other peers and then discuss your findings with the architect, with zeort and with zeo-ledger and prioritize what should be implemented'. SOW-17 ranked the candidates; this is item 3, the only one with no dependency, run in parallel on the Architect's instruction"
implements: ZEOMESSENGER-SOW-17-protocol-recon-rev-b.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: 4f1ac280b
last_head_work_repo: a791fed2
spec: "receipt-chain/v1: each attribution receipt line carries prev, the sha256 of the previous line's exact bytes, with the literal genesis on the first. Certificate Transparency (RFC 6962) minus its signatures. zmsg receipts head | verify [FILE] [EXPECTED_HEAD]."
done_when: "an edit, a removal from the middle or a reorder is detected with a non-zero exit and a located line; a truncation and a wholesale rewrite are DETECTED ONLY against a retained head and the verifier SAYS SO in its own output rather than answering ok; the server chains its own receipts and a restart continues one chain; and a failed write does not advance the head."
next_three_acts:
  - "the Architect: review the PR. The limit he attached is implemented as stated output rather than closed, because the Recorder's socket does not exist"
  - "SOW-08 item A, whoever owns it: the Recorder's socket is the missing half. Until a head is published where no seat can rewrite it, this chain is evidence only to a reader who already held an earlier head"
  - "ZEO-RT: items 1, 2 and 4 of SOW-17 still wait on the per-record modification sequence decision; this item was separated precisely because it did not"
ledger:
  - claim: the-chain-detects-an-edit-a-removal-from-the-middle-and-a-reorder
    state: SHIPPED
    commit: zeomessenger@3b9af283
    gate: "bash tests/receipt-chain-v1.sh (42 passed, 0 failed, three consecutive runs); go test -race ./cmd/zmsgd/"
    check: "Each line carries prev, the sha256 of the PREVIOUS LINE'S EXACT BYTES; the first carries the literal genesis. Fixtures: a one-field edit to line 2 of a three-line file exits 5 with 'BROKEN at line 3' and prints both hashes so the break can be recomputed by hand; swapping two lines exits 5, because order is what a chain is; the Go fixture performs the same tamper on a real server receipt, asserts the following line's prev no longer matches, and FAILS LOUDLY if its target string is absent rather than tampering with nothing -- which is the bug its first version had, replacing \"operation\":\"whoami\" that the server never writes, since the server's operation is \"GET /v1/whoami\"."
  - claim: truncation-and-a-wholesale-rewrite-are-invisible-and-the-verifier-says-so
    state: SHIPPED
    commit: zeomessenger@3b9af283
    gate: "bash tests/receipt-chain-v1.sh, fixtures 4 and 5"
    check: "A TRUNCATED FILE IS A VALID CHAIN -- cutting it short leaves a perfect prefix -- and a chain recomputed from scratch is also valid, because there are no signatures and every seat runs as the same macOS user (elders r35 1.3). Both are asserted as PASSING fixtures, not described: 'a truncated file is a VALID chain, which is the limit, not a bug' and 'a chain recomputed from scratch passes with no head to check against'. So verify prints which of the three it cannot see, why, that the missing half is the Recorder, that the Recorder does not exist yet, and how to turn it into a real check; six fixtures hold it to that text. A verifier answering a bare 'ok' over a truncated file would be the overclaim the Architect warned about, and those fixtures are what would catch its return."
  - claim: a-retained-head-is-what-turns-the-field-into-evidence
    state: SHIPPED
    commit: zeomessenger@3b9af283
    gate: "bash tests/receipt-chain-v1.sh, fixture 5"
    check: "verify takes an expected head as its third argument and reports one of three verdicts: an exact match ('nothing was appended, removed or truncated since'), the head found EARLIER in the file ('it grew by append only since you saw it', exit 0, because append-only growth is the expected state), or 'BUT THE HEAD YOU HELD, <h>, IS NOWHERE IN THIS FILE' with the three things that could mean, exit 5. Proven by the pair that matters: the SAME truncation the chain could not see exits 5 against a held head, and the SAME forged chain that passes with no head is refused with one. That pair is the whole difference between a hash field and evidence."
  - claim: the-server-keeps-one-chain-across-a-restart-and-a-failed-write-does-not-advance-the-head
    state: SHIPPED
    commit: zeomessenger@3b9af283
    gate: "go test -race ./cmd/zmsgd/ (TestSeedingTheHeadFromAnExistingFile, TestAFailedWriteDoesNotAdvanceTheHead, TestAnEmptyOrAbsentFileStartsAtGenesis)"
    check: "zmsgd holds the head in memory and seeds it ONCE from the file's last line at the first write: re-reading a file that grows by ~11,500 lines per remote seat per day on every write would be quadratic, and a head that disagrees with the file is exactly the condition this is meant to surface, so the seed is deliberately not retried per write. A restart therefore continues one chain -- asserted by writing a receipt against a pre-existing file and checking its prev is the hash of that file's last line. A FAILED write does not advance the head: otherwise the next good line would carry a prev hashing nothing in the file and read as a break nobody caused, so the head advances only after the write succeeds, with the directory-as-path fixture proving it. An absent, empty or newline-only file starts at genesis."
  - claim: the-verifier-cried-broken-at-line-1-over-the-untampered-live-file
    state: SHIPPED
    commit: zeomessenger@eff930f2
    gate: "bash tests/receipt-chain-v1.sh (52 passed, 0 failed, three consecutive runs), fixture block 6b"
    check: "Found by running verify against the REAL file rather than only against fixtures. The live CLI receipts hold 3,921 lines, 3,495 written before prev existed, so the walk answered 'BROKEN at line 1: prev is MISSING' over a file nobody had touched. That is exactly the failure SOW-17's own recon measured -- 80 to 99.4% of clinical alarms false, 49 to 96% overridden -- and one such run teaches every seat the verifier cries wolf, which is the same argument this SOW already makes against a verifier that answers a bare 'ok'. A CONTIGUOUS LEADING RUN without prev is now history: not checked, counted, and reported as 'NOT COVERED ... UNPROTECTED' with the line the chain begins at. The join needed no special case and the live file proves it -- the first chained line's prev, baa56253..., is the sha256 of line 3,495 -- because pre-chain lines still advance the expectation. OUTSIDE that run a missing prev IS a break, exiting 5, since excusing it anywhere would hand anyone a way to drop a line out of the chain by deleting one key. The server needed no change: seedChainHead hashes the last line whether or not it carries a prev."
  - claim: the-chain-forked-under-concurrent-writers-and-cried-tampering-in-normal-use
    state: SHIPPED
    commit: zeomessenger@a791fed2
    gate: "the Architect's own reproduction, /Volumes/ZeoWork/zeo-evidence/architect/repro/zeomessenger-pr22/zm23-race-v1.sh <checkout> 20; bash tests/receipt-chain-v1.sh (56 passed, fixture block 6c); go test -race ./cmd/zmsgd/ (TestConcurrentProcessesDoNotForkTheChain)"
    check: "PR 23 F1, BLOCKING, reproduced with his fixture before anything was changed: 20 concurrent sends produced 21 lines carrying only 7 distinct prev values and verify reported BROKEN at line 5. Seats on this host write that file at once, so the chain cried TAMPERING IN NORMAL USE -- the same false alarm as the pre-chain defect, from a different cause, and a chain that is wrong whenever two seats act at once would be ignored by the second day. Read-head-and-append is now ONE critical section under an exclusive flock on the receipts file (flock, not a lock file, because the kernel releases it when the process dies). His repro now: 21 lines, 21 distinct prev, intact. THE SERVER HAD THE SAME DEFECT ONE LEVEL UP, as he noted: receiptMu orders one process, so two overlapping zmsgd processes during a restart forked identically; zmsgd now takes the same flock and the in-memory head is GONE, read under the lock on every write from a BOUNDED 64 KiB tail, so the quadratic cost that justified caching is gone with it. The Go fixture re-executes the test binary 24 times rather than using goroutines, because a mutex makes a goroutine fixture pass against the broken code; verified to have teeth -- with the flock removed it fails with the same signature the Architect reported, 4 distinct prev values over 24 lines."
  - claim: nothing-in-this-item-is-installed-so-the-chain-records-only-what-a-checkout-does
    state: SHIPPED
    commit: zeomessenger@a791fed2
    gate: "grep -c cli_receipt on the installed CLI returns 0; cmd/zmsgd/receipt.go does not exist at the serving build ab915551; all 4,598 lines of zmsg-cli-receipts.jsonl carry transport local-cli and there is no zmsgd-receipts.jsonl"
    check: "Found while answering an unrelated question from zeoapp, and it corrects something I had already told ZEO-LEDGER. The INSTALLED CLI has no receipt code at all, and the SERVING zmsgd has no receipt.go - its build commit predates Phase 0 by 54 commits of main. So receipts, and therefore this chain, are written ONLY when bin/zmsg runs from an unmerged checkout, which in practice means this seat's own session. I had told ZEO-LEDGER their importer could keep the head and check it every run, and that the check would turn truncation into a detectable event. The CHAIN claim was true and verified over 1,063 lines; the claim that the lines would KEEP ARRIVING I implied without measuring, and those are different claims. A head check over a file the deployed system does not feed would pass quietly while telling the reader almost nothing - which is worse than failing, because a quiet pass reads as evidence. Corrected to them in msg-zeomessenger-20261010T174132Z-95c45c with the recommendation to build the path but treat its passing as a dry run until PR 19 and PR 23 are installed, and to rely meanwhile on the per-file sha256 their intake already records."
  - claim: one-torn-final-write-makes-the-whole-receipts-file-permanently-unverifiable
    state: FINDING
    commit: zeomessenger@8c0720c6
    gate: "built a two-line chain, appended a partial record with no trailing newline, and ran zmsg receipts verify; then read headOfFile against the same shape"
    check: "Surfaced by ZEO-RT reviewing a DIFFERENT document - their C3 on SOW-20 says reopening by re-reading the last line assumes that line survived a crash completely. It applies to THIS SHIPPED CODE. Measured: with a torn final record - a partial write with no newline, which is what a power loss mid-append leaves - zmsg receipts verify REFUSES THE WHOLE FILE with 'is not JSON Lines'. That is the safe direction and no false intact is produced, so the chain does not lie. But two consequences are not acceptable as a resting state. FIRST, the refusal covers the VALID PREFIX too, so a reader holding an earlier head can no longer verify the part that is fine - the evidence is destroyed by one bad byte rather than bounded to it. SECOND, and worse, the server would CHAIN ONTO the torn line: headOfFile takes the last newline-delimited segment and hashes it whatever it contains, so the partial record becomes a permanent link and the file is unverifiable from then on. Neither silent truncation nor repair is acceptable (RT), so the remedy is one of: validate the last record before seeding and REFUSE TO APPEND with an explicit unverifiable state, or a reviewed valid-prefix recovery that preserves the damaged suffix and cannot reuse a possibly-accepted sequence. Not yet implemented; recorded against the shipped code rather than left to be discovered after a crash. Mitigation today: nothing in this item is installed, so no live file can be in this state yet."
  - claim: the-limit-is-stated-in-three-places-because-a-limit-in-one-comment-rots
    state: SHIPPED
    commit: zeomessenger@3b9af283
    gate: "git show 3b9af283 -- README.md bin/zmsg cmd/zmsgd/receipt.go"
    check: "The Architect's condition was: 'CT without signatures proves order and append-only only to someone who holds an earlier head. Publish the head somewhere a seat can't rewrite, such as the Recorder, or say what it does not prove.' The Recorder's socket does not exist (SOW-08 item A), so the second branch was taken, three times over: the README's 'The hash chain over the receipts' section, the comment block above chain_head in bin/zmsg and above the chain in cmd/zmsgd/receipt.go, and the verifier's OWN OUTPUT. The README's earlier flat claim 'It is not tamper-evident' was corrected rather than deleted -- it now names which of the three tampers the chain catches, because the difference is the entire value of the field."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `SHIPPED` · **Lifecycle:** DECISION-RECORD
· **Rev:** e · **Implements:** SOW-17 item 3

# zeomessenger SOW-18: a hash chain over the attribution receipts, and the half of it that is a disclosure

**One line:** Certificate Transparency minus its signatures, which proves **exactly one** of the three ways a
receipt file can be tampered with — and the other half of the work was making the verifier **say which two it
cannot see**, because the Recorder that would close them does not exist yet.

## 1. Why this item, and why alone

SOW-17 ranked four candidates from the expanded recon. Items 1, 2 and 4 all turn on one question that is not mine:
will the relay carry a **per-record modification sequence**? That sits with ZEO-RT and ZEO-LEDGER. Item 3 was the
only one that touched nothing but a file this seat already writes.

Both reviewing seats said so independently. The Architect: *"Run 3, the receipt hash chain, in parallel now, since
it has no dependency."* ZEO-LEDGER: *"Your item 3, the hash chain, also lets the importer verify what it received; I
support doing it now, since nothing blocks it."*

## 2. What it is

One field. `prev`, the sha256 of the **previous line's exact bytes**, with the literal `genesis` on the first line.

```
zmsg receipts head [FILE]                   # the sha256 of the last line, or genesis
zmsg receipts verify [FILE] [EXPECTED_HEAD] # walk it; with a head you kept, check against it
```

No accounts, no key material, no new state to keep. `zmsgd` does the same for its own receipts.

## 3. What it proves, and the two things it does not

| Tamper | Chain alone | With a retained head |
|---|---|---|
| A line **edited** | **detected** — one byte breaks every link after it | detected |
| A line **removed from the middle** | **detected** | detected |
| Lines **reordered** | **detected** — order is what a chain is | detected |
| The file **truncated** | *invisible* — a prefix is a perfect chain | **detected** |
| The whole file **rewritten** | *invisible* — no signatures | **detected** |

The right-hand column is the one that matters, and it is a column about the **reader**, not about the file. A chain
without signatures is evidence **only to someone who already held an earlier head**. Any seat on this host can
recompute a consistent chain from scratch, because every seat runs as the same macOS user — elders r35 §1.3 for the
fourth time in this programme.

## 4. The disclosure is the deliverable

The Architect attached a condition when he agreed to run this now:

> CT without signatures proves order and append-only only to someone who holds an earlier head. **Publish the head
> somewhere a seat can't rewrite, such as the Recorder, or say what it does not prove.**

Publishing the head requires the Recorder, whose socket does not exist (SOW-08 item A). So the second branch was
taken — and a limit that lives only in a comment rots, so it is stated in **three** places, including the
verifier's own output:

```
PROVES: no line was edited, removed or reordered WITHIN this file.
DOES NOT PROVE, and you did not give a head to check against:
  TRUNCATION is invisible -- a file cut short is a perfectly valid chain. Pass a head you retained as
  the third argument and this becomes a real check.
  A WHOLESALE REWRITE is invisible too. There are no signatures, so any seat on this host -- all of
  them run as the same macOS user -- can recompute a consistent chain from scratch. Publishing the
  head where no seat can rewrite it is the missing half: that is the Recorder, whose socket does not
  exist yet.
```

**Six fixtures assert that text.** That is deliberate: the plausible regression here is not a broken hash, it is a
future edit that simplifies the output to `ok`. A verifier that implied more than it checked would be worse than no
verifier, and `tests/receipt-chain-v1.sh` is what would catch its return.

The pair that proves the disclosure is honest rather than decorative:

- a chain **recomputed from scratch** passes with no head, and is refused the moment a head is held;
- the **same truncation** the chain cannot see is caught by a held head.

## 5. What this does for the council export

ZEO-LEDGER's reason for supporting the item was not the one I had written down. They pointed out that the chain lets
**the importer verify what it received** — `zmsg council intake` already records each file's sha256, and a head is
the same idea applied to the receipt trail that says the export happened at all. That is the use with an actual
reader, and the reader holds the head by construction: they were given it when they took the export.

## 6. The defect that only a live file could show

Every fixture passed, and then the first run against the **real** receipts file answered:

```
BROKEN at line 1: prev is MISSING, the previous line hashes to genesis
```

over a file nobody had touched. 3,495 of its 3,921 lines predate the field.

This is the alarm this programme's own recon measured, turned on us: a verifier whose **first real-world use is a
false positive** is worse than none, for the same reason a verifier that answers a bare `ok` is — both teach the
reader to stop reading. Two sides of one coin, and I had built the fixtures for one side only.

A contiguous leading run without `prev` is now **history**: not checked, counted, and reported as `NOT COVERED …
UNPROTECTED`. The join required no special case, and the live file is the proof — the first chained line's `prev` is
the sha256 of line 3,495 — because pre-chain lines still advance the expectation. **Outside** that leading run a
missing `prev` is a break: excusing it anywhere else would hand anyone a way to drop a line out of the chain by
deleting one key.

The lesson I would keep: the fixtures tested a file this code had written from scratch, and the only file that
mattered was one it had **inherited**.

## 7. The Architect's blocking finding, and the same defect one level up

F1 on PR 23: **the chain forked under concurrent writers.** `chain_head` read the tail and the append happened
later, with no lock. His reproduction — 20 concurrent sends — produced **21 lines with 7 distinct `prev` values** and
`BROKEN at line 5`.

This is the pre-chain defect again from a different cause, and worse: seats on this host write that file *at the same
time*, so the chain cried tampering **in normal use**. A verifier that is wrong whenever two seats act at once would
be ignored by the second day.

Read-head-and-append is now **one critical section under an exclusive `flock`** on the receipts file. `flock` rather
than a lock file because the kernel releases it when the process dies, so a seat killed mid-append cannot leave a
stale lock the next one has to adjudicate.

**And he caught the same defect one level up, in code he had just called right:** `receiptMu` orders one process, so
two overlapping `zmsgd` processes during a restart fork identically. The server now takes the same `flock`, and the
in-memory head is **gone** — read under the lock on every write. The quadratic cost that justified caching went with
it: the head comes from a **bounded 64 KiB tail**.

The Go fixture re-executes the **test binary** 24 times rather than using goroutines, because a mutex would make a
goroutine fixture pass against the broken code — the defect is cross-process by nature. It was verified to have
teeth: with the `flock` removed it fails with *4 distinct prev values over 24 lines*, the signature he reported.

One prototype bug, the same shape as the live-file defect: when the read window covers the whole file there is no
interior newline, so a one-line file read as empty and the **second** append wrote `genesis` again, forking at line
2. Both implementations carry that case explicitly.

## 8. Two fixture errors, both mine

- The Go tamper fixture first replaced `"operation":"whoami"`, which **the server never writes** — its operation is
  `GET /v1/whoami`. It changed nothing, tampered with nothing, and passed. It now fails loudly when its target
  string is absent. A fixture that can pass without performing its own premise is the class of error I keep finding
  after the fact in this programme.
- The shell fixtures match the verifier's prose against a **whitespace-squeezed** copy. The first version matched
  the wrapped text and failed on a phrase spanning a newline, which is a finding about line breaks and not about
  what the verifier says.

## 9. One torn write, found by a review of a different document

ZEO-RT's **C3** on SOW-20 — *reopening by re-reading the last line assumes that line survived a crash completely* —
applies to **this shipped code**. Measured, not reasoned about:

- A torn final record (partial write, no newline) makes `zmsg receipts verify` **refuse the whole file**: *is not
  JSON Lines*. Safe direction — it never reports a false *intact*.
- But the refusal covers the **valid prefix** too, so a reader holding an earlier head loses the ability to verify
  the part that is fine. One bad byte destroys the evidence instead of bounding it.
- And the server would **chain onto** the torn line: `headOfFile` hashes the last newline-delimited segment whatever
  it contains, so a partial record becomes a permanent link and the file is unverifiable from then on.

Neither silent truncation nor repair is acceptable, so the remedy is either **refuse to append with an explicit
unverifiable state**, or a **reviewed valid-prefix recovery** that preserves the damaged suffix and cannot reuse a
possibly-accepted sequence. Not implemented. Recorded now rather than discovered after a crash — and nothing in this
item is installed, so no live file can be in this state yet.

## 10. Nothing in this item is installed, which I implied otherwise

Measured while answering zeoapp: the **installed CLI has no receipt code at all**, and the **serving `zmsgd` has no
`receipt.go`** — its build commit is 54 commits of `main` behind, predating Phase 0. All 4,598 receipt lines carry
`transport: local-cli`, and no server receipts file exists. So the chain records **only what a checkout does**.

I had told ZEO-LEDGER their importer could keep the head and check it every run. What I had verified was that the
chain was **intact over 1,063 lines**. What I had not verified was that the lines would **keep arriving** — and those
are different claims. A head check over a file the deployed system does not feed would **pass quietly** while telling
the reader almost nothing, which is worse than failing, because a quiet pass reads as evidence.

Corrected to them with the recommendation to build the path and treat its passing as a dry run until PRs 19 and 23
are installed, relying meanwhile on the per-file sha256 their intake already records.

## 11. What is still open

The chain is a **floor**, not a fence. The missing half is a head published where no seat can rewrite it, and that
is the Recorder. Until then this subsystem joins the four already waiting on a **per-seat attested principal**: the
honest summary is that we can now prove a receipt file was not edited in place, to a reader who kept a head, and
nothing more.
