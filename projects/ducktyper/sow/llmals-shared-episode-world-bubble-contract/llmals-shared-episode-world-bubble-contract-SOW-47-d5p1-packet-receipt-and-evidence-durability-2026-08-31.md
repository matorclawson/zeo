---
sow: llmals-shared-episode-world-bubble-contract
n: 47
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: RECON
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Sparring work queue and SOW-46 destination naming; RULING-400 s4.2 bounded D5-P1"
branch: master/ducktyper-p1-window-and-incidents-20260831
last_head_sow_repo: 2f42f832412dd75aa0b391ea8383974aa1abbc3d
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: GATE-CLOSED
standdown_ground: "D5-P1 packet built and Master-verified by independent re-run; evidence durability executed and verified. Awaiting Sparring review against RULING-400 s4. No self-acceptance, no P2."
next_three_acts: ["Sparring reviews this packet against RULING-400 s4", "rule the two findings below", "no P2 absent explicit authority"]
supersedes: 46
ledger:
  - claim: d5p1-packet-reproduces-under-master-rerun
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "RULING-400 s4 D5-P1; SOW-44 six-item scope"
    check: "Master ran the orchestrator independently: node .studio/d5p1-scratch/scripts/run-all.mjs from the work worktree -> exit 0, all four injection cases classified EXPECTED, bugs [] in the ledger, ground unchanged after."
  - claim: no-inline-domain-values-in-p1-graders
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "SPARRING-RULING-STRUCTURAL-LITERALS-CONTRACT-SOURCED-2026-08-31"
    check: "40 PropKind names extracted from live source, grep -F -f against all six check-*.mjs graders -> 0 each; positive control on a file containing a kind list -> nonzero, so the zero is meaningful."
  - claim: evidence-durability-executed-and-verified
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "SOW-46 charter verification plan"
    check: "shasum -a 256 -c of inventory v6 at the destination -> 1157 OK, 0 FAILED; blind contract at its own separate root -> 2627c301...; four named artifacts spot-checked OK; /tmp originals intact."
  - claim: ducktyper-ground-unchanged-across-p1
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "SOW-44 bound starting head"
    check: "HEAD 5bf36ac2..., git status --porcelain empty, package.json a83f9ef1..., package-lock.json 45df37ec... — identical before the packet, after the packet, and after Master's own re-run."
---

# SOW-47 — D5-P1 packet receipt and evidence durability

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** FINDING

The bounded D5-P1 packet, built by a spawned stream seat and **verified by this
Master seat through independent re-run**, plus execution of the SOW-46 durability
charter against the destinations Sparring named. **No self-acceptance.** Sparring
reviews against RULING-400 §4.

## D5-P1, the six items

Receipt root `/tmp/ducktyper-d5p1-20260831/v1/`, 45 files, `MANIFEST-sha256.txt`
verified by this seat at **44 entries, 44 OK, 0 FAILED**.

1. **Production browser path** — three independent agreements: the repo's own
   `remotionBrowserExecutablePath()`, `@remotion/renderer`'s internal
   `BrowserFetcher` revision info, and a **live `ps` observation during an actual
   render** whose argv[0] matched byte-for-byte across main, gpu, utility and two
   renderer children. Binary re-hashed by me: `b469d05c…`, matching the accepted
   SOW-33 probe.
2. **Raw RGBA** — real unmodified production `renderElement`/`WallPanel` under a
   real ancestor CSS blur, decoded to 400×400×4; support box and 17,092 painted
   pixels recorded, decoded-pixel hash bound.
3. **Capture extent and guard** — 40px guard ring, max alpha 0 on the control,
   decoded dimensions matching the declared composition.
4. **Visible-vs-hidden isolation** — **0** differing pixels outside the prop's
   own support box, 17,092 inside. The toggle demonstrably acts, and acts only
   where it should.
5. **Determinism** — identical decoded-RGBA hash across 3 same-process renders
   and a fresh-process render with its own bundle and browser; 8 separate control
   PNGs byte-identical.
6. **Fail-closed, proven by injection with controls** — all four required
   conditions, each its own OS process with a real exit code and the *same* code
   path for control and injection:

| Case | Control | Inject | Diagnostic |
| --- | --- | --- | --- |
| missing identity | 0 | **1** | `MISSING_PROP_IDENTITY` |
| coverage gap | 0 | **1** | `CAPTURE_COVERAGE_GAP` |
| guard contact | 0 | **1** | `GUARD_BAND_CONTACT` |
| changed context | 0 | **1** | `PRODUCTION_CONTEXT_CHANGED` |

## Master's independent verification

Ground re-checked by me before and after: HEAD `5bf36ac2…`, status empty,
`package.json` `a83f9ef1…`, `package-lock.json` `45df37ec…` — unchanged
throughout, including after my own re-run.

**I re-ran the whole packet myself** via `run-all.mjs` from the work worktree:
**exit 0**, every injection classified `EXPECTED`, `bugs: []`, ground unchanged.
That is the acceptance-relevant reproduction, not the seat's own report of it.

**Truth-table test:** all 40 `PropKind` names extracted from live source and
matched against the six graders — **0 each**, with a positive control returning
nonzero so the zero means something.

**On the structural-literals ruling**, the seat made a judgment and flagged it
rather than burying it, which was correct. I reviewed it and concur: every value
in `contract/expected-contract.json` is either a probe **input** the seat chose
(prop kind, placement, blur, the invalid-kind string) or a **tautological
invariant** (decoded dimensions must equal declared dimensions; a guard ring is
zero-alpha by definition). No *observed* output — notably the support-box
coordinates — is used as a pass/fail criterion; those are reported, not graded
against. The ruling prohibits encoding production facts; a value you injected is
not a fact you discovered. Sparring may still rule otherwise, and the judgment is
surfaced here for exactly that reason.

## FINDING 1 — the durable copy of the D5-P1 instruments is not executable

`/tmp/ducktyper-d5p1-20260831/v1/scripts/` **cannot run**. Its modules import
`sharp` as a bare specifier, and ESM resolves bare specifiers relative to the
**importing file**, not the working directory — so from that root the resolution
walks `/tmp/…/v1/scripts → /tmp/…/v1 → /tmp → /` and never reaches the
worktree's `node_modules`. Reproduced: `ERR_MODULE_NOT_FOUND: Cannot find package
'sharp'`.

The only executable copy lives at `.studio/d5p1-scratch/` **inside the DuckTyper
worktree**, which is gitignored (`.gitignore:140`) — correct, it never dirtied
the tree — and **disposable**. This program has already had one work worktree
reconciled away mid-flight. So the runnable copy is the volatile one and the
archived one is inert.

That matters for acceptance, not just tidiness: an independent re-run is the
mechanism, and a receipt root that cannot be executed from where it is stored
cannot be independently re-run. The same hazard applies to the D5-P0 instruments
just promoted to durable storage.

**Disclosed against myself:** my first two attempts to re-run these checks failed
and I briefly read that as an instrument defect. It was my error — I invoked the
checks standalone without the bundle `serveUrl` the orchestrator supplies. The
instruments are fine; my invocation was not. The finding above is the narrower
fact that survived after I ran them correctly.

## FINDING 2 — Packet E inverted the board signal for six streams

Packet E filed its RECON successors **after** its HELD successors, so for the six
streams that received both — `e04-integrated-packet`, `rasa-episode`,
`episode-music-release`, `episode-zeppelin-infoprop`,
`information-display-props`, `sfx-vault` — the chain tail is now `FINDING`, not
`HELD`. Those rows moved out of `PAUSED` and into **`RESTING — done, not your
attention`**. `PAUSED` fell 61 → 45; `RESTING` rose 178 → 194.

The seat flagged this itself as a bucket-semantics judgment it was not empowered
to make. It was right to flag it, and the flag is correct: **this defeats Packet
E's own success criterion.** The packet exists so the board predicts what may
execute, and six Episode-004-gated streams now read as needing no attention. The
HELD successors still exist in the chains, so nothing is lost — but the board is
the instrument the packet was meant to repair, and for those six it now reads
worse than before.

The repair is forward, not an edit: one further successor per affected stream,
resting at `HELD`, carrying **both** facts — gated by RULING-383/397/400 **and**
declared branch absent. I have not filed those yet; ordering them is Sparring's
call if it disagrees that `HELD` is the honest bucket for a stream that is both
ruling-gated and missing its branch.

## Evidence durability — executed and verified

Destinations named by Sparring, and **kept separate**, which is the load-bearing
property: `/Users/rodbot/evidence/ducktyper-d5p0-instruments/` and
`/Users/rodbot/evidence-contracts/ducktyper-d5p0-blind-contract/`. Verified
neither is nested inside the other, because a blind contract stored beside the
instruments it grades stops being evidence of independence.

Verification per the charter: destination manifest **1157 OK, 0 FAILED**;
manifest self-hash `aea62373…`; blind contract at its own root `2627c301…`; four
named artifacts spot-checked OK so the check is not purely manifest-circular; and
**both `/tmp` originals left intact** — a copy is not durable until the
destination verifies.

## Holds, unchanged

RULING-383 first. RULING-397 keeps Fixture 994 rejected. RULING-400 keeps A4
permanently stopped. **P2, P3, production placement, full baseline, checkpoint B,
D6, Episode 004, product advancement and perceptual acceptance remain
prohibited.** This packet is one bounded D5-P1 and claims nothing beyond it. No
DuckTyper tracked byte was written.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
