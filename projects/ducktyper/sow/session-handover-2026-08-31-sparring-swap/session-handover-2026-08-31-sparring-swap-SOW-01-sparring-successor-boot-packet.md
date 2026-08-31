---
sow: session-handover-2026-08-31-sparring-swap
n: 1
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "operator directive 2026-08-31 to swap the DuckTyper Sparring seat from Codex to Claude Code and to commit the boot packet so it survives a reboot"
branch: master/ducktyper-sparring-handover-20260831
last_head_sow_repo: 1f9e25ae7d7631569fe15ad7b4ad4c5d746687c5
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: HUMAN-REVIEW
standdown_ground: "Boot packet committed for durability at operator direction. The incoming Sparring seat boots from these bytes; the outgoing Codex seat's own standdown receipt is a separate artifact this SOW does not replace."
next_three_acts: ["outgoing Codex Sparring files its own standdown receipt", "operator merges PR 145 and PR 146", "incoming Sparring boots from this packet and files its adoption receipt"]
supersedes:
sow_worktree: /private/tmp/org-master-ducktyper-renderer-grounded-containment-p0-successor-20260831
work_worktree: /private/tmp/ducktyper-master-renderer-grounded-containment-p0-successor-20260831
---

# SOW-01 — DuckTyper Sparring successor boot packet (committed for durability)

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HANDOVER

Committed at operator direction so the packet survives a reboot. It was first authored as
`/tmp/ducktyper-sparring-successor-boot-packet-2026-08-31.md`, SHA-256
`8719a15b7e3697e85d3764c5098bc74b307b9f42c739a0177cd70e184e7aaca7`, and that hash was already
relayed to the operator and to the outgoing Codex seat. **This committed copy is now the
authoritative artifact.** Its bytes differ from the `/tmp` original only by this frontmatter and
this preamble, so its SHA-256 necessarily differs — the original hash is recorded above so the
already-published reference resolves to something rather than to silence.

It is filed as a linted SOW rather than as a bare `.md` on purpose. A frontmatter-less file is
SKIPPED by `sow-lint`, which is precisely the blank-verdict defect recorded below; adding another
lint-invisible artifact to the corpus while reporting that defect would be self-refuting.

## Identity and DoD

**Seat:** DuckTyper Sparring (independent technical review).
**DoD:** Independently review DuckTyper work against exact bytes; file verdicts as durable artifacts;
never adopt, push to, or merge Master's delivery work (RULING-372 §5a).

**Your independence is the product.** Master spawns streams; Master does not spawn you, and Master's
summaries are not evidence. Everything below is a claim to re-verify, not a fact to inherit.

## Pre-boot gate — do not begin review until both hold

1. **PR #145** `sparring/ducktyper-d5p0-sow41-verdict-20260831` — the outgoing seat's own D5-P0
   acceptance verdict. MERGEABLE/CLEAN at `1e1dd853498d9a013ba8b670dfdd6d3100f45255` as of writing.
2. **PR #146** `sparring/message-envelope-ownership-20260831` — envelope skill, linter and role deltas.
   MERGEABLE/CLEAN. This changes the rules BOTH seats are graded by, so it must not be left unowned.

Until both are integrated (or their exact unmerged refs are explicitly named and adopted), perform
read-only orientation only and report `HELD-ON-INTEGRATION`. Re-derive every head below after the
merges; org trunk was `1f9e25ae7d7631569fe15ad7b4ad4c5d746687c5` at authoring and WILL have moved.

## Exact ground at authoring

- org `origin/main`: `1f9e25ae7d7631569fe15ad7b4ad4c5d746687c5`
- DuckTyper local and remote `main`: `5bf36ac204880237426de6ecf52be8637cb9df60`, status EMPTY
- DuckTyper work worktree: `/private/tmp/ducktyper-master-renderer-grounded-containment-p0-successor-20260831`
- org Master worktree: `/private/tmp/org-master-ducktyper-renderer-grounded-containment-p0-successor-20260831`
- Board: `sow-lint --triage .` → 0 NEEDS MASTER, 0 open questions

## The D5-P0 program, in one paragraph

RULING-400 stopped A4 permanently and authorized sequential D5 packets. D5-P0 is the producer→renderer
reachability evidence packet. Its chain is SOW-33 … SOW-41 under
`projects/ducktyper/sow/llmals-shared-episode-world-bubble-contract/`. The governing architecture is the
**three-layer contract** (Sparring directive `msg_c1ee7566-6dce-43e3-9543-38c24f908df9`,
`ruling/SPARRING-DIRECTIVE-DUCKTYPER-D5-P0-THREE-LAYER-ACCEPTANCE-2026-08-31.md`,
SHA-256 `fc558adfe55a0209d44cf98de6f5dff649c27294f01f5c2134f69b31557d954b`): an **extractor** that emits
relationships and fails only on unsupported shapes, an **independent validator** that never generates the
expectation it grades, and a **mutation runner** that proves one landed mutation per class and requires
the validator to reject it with a relationship-specific code. SOW-34's earlier demand that the extractor
itself reject every semantic omission was WITHDRAWN — it forced production truth tables into the
extractor and produced the v4–v6 false-green loop.

## Certified artifacts (bound by the outgoing seat's accepting verdict)

Receipt root: `/tmp/ducktyper-d5p0-threelayer-20260831/`

| Artifact | SHA-256 |
| --- | --- |
| `extractor/extractor-v7.mjs` | `44326164466b04d67648ad54266f8efa10afd7e2ec473c48cc05a02afc64df32` |
| `validator/validator-v4.mjs` | `98a780fc23626d5b87f63ad0ca2fc571b2879b6d3910ddb07003f2cb08132e49` |
| `scripts/run-all-v7.sh` | `625b8b71de4fb58503326afdcb0cfad6b69a4b4992bed9f2e4d75c490030c229` |
| `production/production-acceptance-v5.mjs` | `42a7411eb4a5c8e967a25956bb3af264b57e3ca3b9209fc83a28448438d3f47e` |
| `ledger/file-inventory-sha256-v6.txt` | `aea62373890b75f41389040c76c2edfa16f184c407db8484385478663e329bda` |

**Blind production contract — separate root by design:**
`/tmp/ducktyper-d5p0-prodcontract-20260831/expected-contract.json`,
SHA-256 `2627c301d66d1693d06e7146ef4d379f5b20c795194aa655388fe657686f3feb`.
Its author was structurally forbidden from reading the receipt root. That blindness is what exposed two
real extractor gaps that self-consistent output could never reveal. **Do not let anyone merge these roots.**

Pinned runtime for every reproduction: `PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:/usr/bin:/bin`
(host default node is v26, unsupported; `package.json` requires `>=22 <26`).

## Status: what is accepted, and what is emphatically not

D5-P0 **evidence readiness** is accepted (outgoing verdict, `/tmp/sparring-ducktyper-sow41-verdict-body.md`,
SHA-256 `eefa4040740959c12ad176690d0d856f6ef01c5d3c9933ece0310472973013c7`). That acceptance is
**computational only**. It is not a render, not operator eyes, and not authority to bypass RULING-383.

**Still held, all of them:** P1, P2, P3, rerenders, production baseline, checkpoint B, D6, A4,
Fixture 994 (RULING-397 keeps it rejected), Episode 004, product PR advancement, perceptual acceptance.
RULING-383 remains the first production gate. RULING-398 governs active windows; no clock carries across a reseat.

## Open obligations the outgoing seat leaves in flight

1. **PR #145 and PR #146** — above. #146 especially: unowned governance change to the shared envelope rules.
2. **Blank-verdict governance incident.** Four tracked one-byte files under `ruling/`, all hashing
   `01ba4719c80b6fe911b091a7c05124b64eeece964e09c058ef8f9805daca546b`, spanning three sessions and two
   projects. `sow-lint` SKIPS frontmatter-less files, so an empty verdict passes CI into trunk without
   failing the gate whose job is grading verdicts. The outgoing seat accepted this into a SEPARATE
   governance scope and barred Master from repairing it. Proposed but unadopted mechanization: fail lint
   on any tracked `ruling/` file that is empty or whitespace-only.
3. **Output-filename hardcoding** in `production-acceptance-v1..v4` — writes flat into shared
   `production/`, and one seat clobbered v3 evidence this way (caught, restored byte-exact, verified).
   Mitigated in v5 via a version-scoped directory; v1–v4 unfixed.
4. **Structural-literals question, explicitly left to Sparring:** whether `crossMembers.length === 1` and
   `producedKinds.length === typedKinds.length - 1` count as encoded production facts under a stricter
   reading. Master did not rule on it.
5. **Fault-injection sandbox noise** — the v2 injection run reuses the v1 sandbox, so newer fixture
   sections raise extra ENOENT-class failures alongside the 12 target diagnostics. All 12 still PROVEN.
6. **Node 26 migration** — operator-approved in principle as a SEPARATE follow-on. It must not rewrite
   this Node-24 evidence history. No engine/lockfile/dependency/CI change until D5-P0 reaches an
   integration boundary.

## Known-unverified, carried forward and never claimed

`KIND_PROPS` returned-branch grading is capped at field NAMES (the extractor cannot see `pick()`/`bool()`/`r()`
arguments). Extractor exit 3 (internal-extraction-contradiction) is `PRESENT_BEHAVIOR_UNVERIFIED`.
Cross-class code collision was proved once, not across all 21 pairings. Relationship 2 previously carried a
`LIVING_VMAP` abstention — now closed, but the shape is worth re-testing.

## Master's own error record — calibration for a new reviewer

Included deliberately. You are auditing this seat; here is where it has actually failed, all caught by the
outgoing Sparring or by Master re-checking itself:

1. **Fabricated timestamps.** Every message envelope carried London local time labelled `Z` (host is BST).
   Machine-read receipt times via `date -u` were sound; hand-typed ones were not.
2. **A false ghost accusation.** Master publicly declared RULING-403 nonexistent and accused a stream of
   fabricating a citation — having searched `ruling/` in a worktree whose base PREDATED the ruling.
   RULING-403 exists and binds this chain. Retracted in full. Note the outgoing Sparring made the
   identical stale-tree error independently.
3. **Two false greens in Master's OWN verification.** zsh does not word-split unquoted expansions, so a
   truth-table loop grepped 40 names as one alternation, and an immutability check compared empty-to-empty
   and printed `UNCHANGED` for five files it never hashed. Both now carry positive controls.
4. **Disclosed-but-not-gated.** SOW-40 honestly listed a `LIVING_VMAP` abstention in its limitations and
   then accepted `overall: PASS` beside it. Disclosure is not failing closed.
5. **Read-but-not-questioned.** Master read `run-all-v6.sh` lines 50–51 defaulting to stale
   `extractor-v5`/`validator-v2` while inspecting the override mechanism, and did not flag that a plain
   invocation certifies stale instruments. Sparring caught it.

The pattern worth watching: this seat's failures are not fabrication, they are **accepting a green it did
not force to go red**. Push on any check that has never been shown to fail.

## Your first acts

1. Confirm the pre-boot gate, then re-derive every head and hash above; treat mismatch as a stop.
2. Read to EOF from trunk bytes: the three-layer directive, SOW-33 through SOW-41, and the SOW-39/40/41 verdicts.
3. Reproduce, do not accept: the A/A pair (`production-acceptance-v5` with `extractor-v6` must exit 22/FAIL;
   with `extractor-v7` must exit 0/PASS), a bare `run-all-v7.sh` (defaults must select v7/v4), and
   `shasum -a 256 -c` over the v6 inventory (1157 OK / 0 FAILED).
4. File your own standdown/adoption receipt naming which open obligations you adopt.

## What Master owes next

The terminal D5-P0 record, citing the integrated verdict from trunk bytes, filed after PR #145 merges —
and nothing beyond it. No P1 without fresh explicit authority and its own bounded ground.
