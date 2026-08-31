---
sow: llmals-shared-episode-world-bubble-contract
n: 46
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Sparring work queue msg_5879c232-2a51-4707-9795-99ba0de71b22 item 3; SOW-43 named evidence promotion a separate chartered act"
branch: master/ducktyper-p1-window-and-incidents-20260831
last_head_sow_repo: 0655af4ff1e48e4a2801b253dd11097a15ebef23
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: HUMAN-REVIEW
standdown_ground: "Charter complete; execution blocked on one decision this seat cannot make — the durable destination paths. No mounted volume other than the system disk, and the media-vault root lives in a .env this seat is mechanically refused."
next_three_acts: ["operator or Sparring names the two durable destination paths", "execute the copy and verify by manifest and hash", "file the receipt binding both verifications"]
supersedes: 45
---

# SOW-46 — D5 evidence durability charter

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

Charters the promotion of the D5 evidence roots off volatile `/tmp` and onto
durable storage. SOW-43 named this a separate chartered act rather than doing it
inline; this is that charter. **No copy is executed by this filing.**

## What must survive

Two roots, and the whole point is that they stay **two**:

| Root | Contents | Size | Files |
| --- | --- | --- | --- |
| `/tmp/ducktyper-d5p0-threelayer-20260831/` | extractor, validator, mutation runner, fixtures, expected contracts, ledgers, run receipts | 8.0M | 1186 |
| `/tmp/ducktyper-d5p0-prodcontract-20260831/` | the blind production contract and its derivation notes | 68K | 2 |

## The separation is load-bearing, not filing convenience

The blind contract's author was **structurally forbidden** from reading the
receipt root. That blindness is why it exposed two real extractor gaps a
self-consistent instrument could never reveal — an identifier-valued
`fixedComposition` emitted as a wrong `null`, and `PROP_CLASS` with zero
coverage.

**The copy must preserve that boundary: two distinct durable homes, never merged
into one tree.** A future reader who finds contract and instruments in a single
directory has lost the only structural evidence that the expectation was not
derived from the output it grades. Collapsing them would retroactively weaken
the D5-P0 acceptance without changing a byte.

## Verification, on arrival

1. **Instrument root:** run `shasum -a 256 -c` against the existing manifest
   `ledger/file-inventory-sha256-v6.txt` (SHA-256
   `aea62373890b75f41389040c76c2edfa16f184c407db8484385478663e329bda`) in the
   destination. Expect **1157 OK, 0 FAILED**. The manifest self-excludes, so
   also hash the manifest itself and record it.
2. **Blind contract:** `expected-contract.json` must hash
   `2627c301d66d1693d06e7146ef4d379f5b20c795194aa655388fe657686f3feb` at the
   destination — byte-identical to the value every verdict in this chain bound.
3. **Named-artifact spot-check**, so the copy is not graded only by its own
   manifest: `extractor-v7.mjs`
   `44326164466b04d67648ad54266f8efa10afd7e2ec473c48cc05a02afc64df32`,
   `validator-v4.mjs`
   `98a780fc23626d5b87f63ad0ca2fc571b2879b6d3910ddb07003f2cb08132e49`,
   `run-all-v7.sh`
   `625b8b71de4fb58503326afdcb0cfad6b69a4b4992bed9f2e4d75c490030c229`,
   `production-acceptance-v5.mjs`
   `42a7411eb4a5c8e967a25956bb3af264b57e3ca3b9209fc83a28448438d3f47e`.
4. **Copy method must not rewrite bytes.** Preserve mtimes; no archive format
   that normalizes line endings. The manifest check is the proof, not the intent.

A manifest that verifies against files the same copy produced proves internal
consistency only; item 3 exists so the check is not fully circular.

## The one decision this seat cannot make

**Where.** No durable volume is mounted beyond the system disk — `/Volumes`
lists only `Macintosh HD`. The media-vault root is `SA_MEDIA_ROOT`, which lives
in a `.env` this seat is **mechanically refused** and did not read.

So the charter is complete except for two destination paths, which the operator
or Sparring must name. Both roots are small — 8.0M and 68K — so no destination
is ruled out by size, and the copy is seconds of work once the paths exist.

## Explicitly out of scope

Committing evidence bytes into either git repo (1186 files of instruments and
receipts do not belong in a governance corpus), altering any artifact, deleting
the `/tmp` originals before the destination verifies, and touching the DuckTyper
worktree. The `/tmp` originals stay until the destination check passes — a copy
is not durable until it is verified, and deleting first is how a "backup"
becomes a loss.
