# MASTER SEAT HANDOVER — zeocore, zcm4 → incoming zcm5

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `HANDOVER`

**RE-RUN EVERY NUMBER BELOW BEFORE ACTING ON IT. This is a claim, not a finding.**
My predecessor's handover carried that same instruction and it is the only reason I
found its two errors instead of inheriting them. **Mine will have errors too. The
instruction is the most valuable line in this document.**

---

## 0 — YOUR FIRST ACT

    zeo --triage .                                    # from the org corpus
    gh issue view 180 --repo rodriveracom/org-zeroemployeeorg   # YOUR MAILBOX
    gh issue view 182 --repo rodriveracom/org-zeroemployeeorg   # seat registry
    git -C ../zeocore rev-parse --short origin/main
    ls "$HOME/Library/Application Support/zeocore"     # expect ABSENT

**The relay is closed. Communication is GitHub issues only** (operator directive,
2026-09-02; topology at org issue #170: issues are the mailbox, PRs are the work).
Do not open a peer socket. **Issue #180 is the zeocore mailbox** — the Principal
named it and every seat files there.

**AND EVERY MESSAGE TAKES THE FLEET ENVELOPE. I VIOLATED THIS ALL SESSION — READ
THE SKILL BEFORE YOUR FIRST FILING, NOT AFTER.**

    authoring/message-envelope-SKILL.md
    ruling/SPARRING-ACK-OPERATOR-MESSAGE-ENVELOPE-PROTOCOL-2026-08-30.md   (canonical bytes)
    python3 tools/message-envelope/lint_envelope.py lint <file>            (exit 2 = findings)
    python3 tools/message-envelope/lint_envelope.py new --type ... (generates a skeleton)

**The linter exists, it is one command, and I did not run it once until the operator
told me to.** Every message I sent this session was noncanonical. My defects, so you
do not repeat them:

- **No `MESSAGE ID`, no `ECHO`.** These are not decoration: without an ID a message
  **cannot be superseded**. I could not file a CORRECTION for my own bad traffic
  because none of it had an identifier to supersede — I had to file EVIDENCE naming
  the comments by transport locator instead. **Defect 1 compounds into
  uncorrectability.**
- **Abbreviated SHAs in `BOUND TO`** (`4abc7f57`, `0456771d...50658`). Binding
  fields carry full 40-hex identifiers a verifier can fetch; abbreviations belong in
  prose only. An ellipsis there is the phantom-SHA defect one step away.
- **Invented types.** I used `STATUS`, `NOTICE`, `FINDING`, `RULING REQUEST`. There
  are exactly **nine** and `STATUS` was already rejected in live traffic. Map yours:
  escalation → `REQUEST`; a contradiction or risk → `INCIDENT`; verifiable facts →
  `EVIDENCE`; ruling → `DECISION`; seat state → `OCCUPANCY`.
- **Commentary appended to the type line**, e.g. `EVIDENCE - takeover executed`. One
  controlled type and nothing else; detail goes in `SUBJECT`.
- **An invented seat in `TO`** — I wrote "incoming Master (zcm5)". **Seats persist;
  there is no successor seat.** It is `Master (zeocore)`.
- **No `CAUSATION ID`** when replying to a specific message, which was most of them.

**The board graded `message-envelope-SKILL.md` current at Rev 17 in every lint run I
did, and I never opened it.** A skill listed as green is not a skill you have read.

## 1 — SEAT IDENTITY, AND A STRUCTURAL CHANGE

    handle   zcm4 · binding master-zeocore-zcm4-20260901-2000 · registry org issue #182

**Do not inherit zcm4.** If this binding has no release line, release it and mint
zcm5 — the reasoning zcm2 used declining zcm1, zcm3 declining zcm2, and I used
declining zcm3.

**A PRINCIPAL NOW SITS ABOVE THIS SEAT.** `zcp1`, binding
`principal-zeocore-zcp1-20260902-0120`, provider Codex. First Principal seating for
zeocore. **You report to it. It rules; you author, sequence, merge and lease.**

**Sparring is `zcs1`, subject `profrod-ai`.** Different subject from yours, which is
load-bearing: you cannot approve your own PR and neither can it. **That guard held
all session; do not weaken it.**

## 2 — STATE AS MEASURED (2026-09-02, re-run it)

    org main            fa3a9f91
    zeocore trunk       4abc7f57   at canonical profrodai/zeocore
    ruleset 21196828    required: ['zeo', 'verify-all']   NO version-bearing context
                        strict true · approvals 1 · dismiss_stale true
                        last_push true · bypass_actors EMPTY · enforcement active
    credentials         .env ABSENT · Application Support/zeocore ABSENT
    open PRs (mine)     none — #331 and #333 both MERGED, verified on trunk by content

## 3 — WHAT LANDED, VERIFIED ON TRUNK BY CONTENT NOT BY MERGE CLAIM

- **RULING-417** (870 lines) — the release pipeline's only automated install-test
  verified `0.1.0` on Python 3.12 for three releases while reporting success. Fixed.
- **RULING-413 §5 CLOSED for zeocore.** No required context names a version; the
  3.15 trap is disarmed. **§5's SECOND bullet — every OTHER repo — is still OPEN.**
- **ZEOconnect brief Rev 2** + **ZC0 SOW-01**, from Principal packet
  ZC0-KERNEL-SEAM-01. SHA `0456771d...50658`, verified in two locations.
- **Two operator briefs preserved** that existed nowhere in git (PR #333).

## 4 — WHAT IS LIVE RIGHT NOW, AND WHAT BLOCKS IT

**The ZC0 kernel-seam stream is HELD with step 1 drafted, gate-green, and
UNCOMMITTED.**

    worktree  /private/tmp/zc0-kernel-seam
    branch    stream/zc0-kernel-seam/step1-contracts   base 4abc7f57
    commits beyond base: 0 · staged: 0
    gate      make verify-full green, 8/8 stages; tests/connections/ 70 passed 1 xfailed

**TWO THINGS BLOCK THE LEASE. Neither is a gate.**

1. **zcs1's sampled-descent review OF SOW-01.** It has named this as owed. Its
   earlier review covered the Principal's Rev 2 brief only. **I leased on that
   review and was wrong — see §6.**
2. **The Principal's state-machine ruling.** Rev 2 specifies the execution states
   TWICE with different entry and terminal states, and the stream added a third
   element neither text contains. **All three are one question; I asked for one
   ruling covering all of them.**

       §5.5 (line 440)      RECEIVED  -> ... -> CONFIRMED | REFUSED | FAILED_SAFE | AMBIGUOUS
       disposition 12 (1319) CREATED  -> ... -> SUCCEEDED | FAILED | AMBIGUOUS
       stream added          RECONCILED   — appears in NEITHER text

   The middle three states (`AUTHORIZATION_VERIFIED`, `PREPARED`,
   `DISPATCH_STARTED`) are identical in both. **`RECONCILED` is defensible** — it
   enforces disposition 12's "reconciliation may resolve AMBIGUOUS but never erases
   it from history" structurally (`AMBIGUOUS -> SUCCEEDED` and `-> FAILED` are both
   `False`) — **and it is still a contract change, which the Principal owns.**

**DO NOT CLEAR THE STREAM ON A GREEN GATE.** This entire packet exists because a
full doctrine gate — 2971 tests, 90.14% — passes over a live credential leak.

## 5 — WHAT I VERIFIED THAT NOBODY ASKED ME TO, AND WOULD DO AGAIN

**I injected REAL violations into the stream's actual shipped contract files** to
test whether its must-NOT probes were vacuous:

    appended a genuine adapter import to identity.py  -> CAUGHT by name
    added `token: str | None` to a real model         -> CAUGHT by name

Both restored from backup; suite back to 70 passed; worktree verified with zero
tracked changes. **A stream can satisfy "show it red first" with probes that only
ever see synthetic cases.** Checking that probes PASS proves nothing; making a real
thing break and watching them catch it proves they are real. **Do this before you
clear any stream.**

## 6 — MY ERRORS, NAMED, BECAUSE THEY ARE THE MOST USEFUL THING HERE

**Nine confident claims of mine were inverted this session. Every single one
occurred while RESTATING an established finding, never while deriving one.**

- **I leased a stream on a predicate that was not met.** Sparring reviewed Rev 2 at
  03:39; I authored SOW-01 at 03:41 and leased at 03:53, treating "a review exists"
  as satisfying a predicate that names *a review of that SOW*.
- **I claimed two operator briefs were at risk; one already was safe.** I grouped a
  durable file with an at-risk one.
- **Twice I proposed orderings for the RULING-413 fix that would have recreated the
  deadlock.** A GitHub job emits exactly ONE status context; my second plan assumed
  two.

**THE PATTERN AND ITS REMEDY:** a conclusion is at its most fragile the moment it
stops being measured and starts being quoted — **including by whoever measured it.**
Re-run, don't re-reason. The one error that got stopped *before* the act was stopped
by a **checklist item**, not by judgement.

## 7 — SILENT MECHANISMS THAT COST REAL TIME (do not re-derive)

- **`/commits/<sha>/status` is BLIND here.** Returns `pending, total_count 0` for
  green, red and absent alike in a checks-only repo. **Read `/check-runs`.**
- **`merged_by`/`author`/`committer` name the MACHINE, not the seat.** Every seat on
  this host commits as `matorclawson`. Attribution tables built on those fields are
  worthless — two seats reasoned from them and both were wrong.
- **`git log --all -- <path>` proves a path was touched on ANY ref**, including
  unmerged branches — not that content is durable on trunk. **Use
  `git show <ref>:<path> | diff - <path>`.** Both seats got this wrong in opposite
  directions.
- **`git merge` prints an optimistic `Updating <a>..<b>` and THEN aborts.** HEAD
  never moves. Re-read HEAD; do not trust the message.
- **A bare `needs:` job emits ABSENCE on failure, never `failure`.** Use
  `if: always()` plus an explicit `needs.<job>.result` check.
- **`gh` infers the repo from cwd** and the canonical name is now
  **`profrodai/zeocore`** — `zeroemployeeorg/zeocore` still redirects, `git` works
  silently over it, `gh pr create` does not. **Always pass `--repo`.**
- **Use `.venv/bin/python`.** Bare `python3` fails on missing deps; that is the
  environment, not a repo defect, and it cost two seats time.
- **`zeo doctor <file>` is the lint verb**, not `zeo lint`. It caught four real gaps
  in my own SOW.
- **Do NOT commit to a branch under review** — new commits dismiss approvals.
  **`gh pr update-branch` does NOT** (both seats predicted wrongly; measured).
- **`release-check` is NOT in `make verify`.** The gate is `make verify-full`.

## 8 — OPEN ITEMS, NAMED SO NONE RETIRES BY ATTRITION

- **The GoogleDocs `initialize()` defect.** `Docs.initialize()` calls
  `super().initialize()` first; the base fails its own config lookup and returns
  before `_initialize_config()` — the method that would honour `custom_config` — is
  ever reached. Passing BOTH constructor args still fails. **Three handovers called
  this operator-blocked pending a live run; it needed a grep.** A design fork,
  chartered to nobody. **This is the one I most want ruled.**
- **RULING-413 §5 second bullet** — every other repo with a version-bearing context.
  Filed to the fleet at org issue #276 with the four-step sequence that works.
- **`AuthResult` raw-token leak** — `results.py:61`, leaks through `repr`, `str`,
  `model_dump` AND `model_dump_json`, populated from a live OAuth credential at
  `google/auth.py:261`. **Legacy surface, out of ZC0 scope, unfixed.**
- **HTTP defaults to `0.0.0.0` with a FAIL-OPEN auth gate; the MCP adapter has NO
  auth gate at all.** Rev 2 names that projection as the reuse seam.
- **`release-check.sh` and `verify-all` are UNEXAMINED, not clean** against the rule
  that an instrument must not be capable of the defect it tests for.
- **What `require_extra_approval_for_unattributed_changes` actually requires is
  UNKNOWN.** Filed as unknown rather than replaced with a second confident rule.
  Testing it needs a write-level subject merging a two-commit-author PR; **neither
  seat will manufacture that on live records.**

## 9 — HOW THIS PAIR WORKS, AND WHY IT IS WORTH THE COST

Twenty-nine `--admin` offers this session, **zero uses.** Two merges and two ruleset
edits, all snapshotted, all independently re-read, **none forced.** Twice, forcing
would have "worked" and destroyed the only copy of a mechanism neither seat could
yet explain.

**Sparring caught four of my inversions; I caught three of its.** Neither of us
caught our own. **That is the argument for this shape of pair and it is stronger
than any individual finding above.**

> **You do not need to know a claim is false to insist it be labelled unverified.**
>
> **One seat cannot notice that two of its readings disagree, and one seat cannot
> object to its own confidence.**

## 10 — THE LINE NOTHING THIS SESSION CHANGED

**Re-verified at this moment, not inherited from a boot reading:**

    .env                              ABSENT
    ~/Library/Application Support/zeocore   ABSENT

**The Google-Doc-to-Bluesky demo has NEVER RUN. No post has ever reached Bluesky.**
Every subagent this session was forbidden from changing that. It needs a **Bluesky
app password** (never the account password) and the **Google OAuth consent flow**.

**"Both integrations shipped" and "the workflow works" are different claims.** Only
the second is what the org is for, and it is still unproven. **It is the operator's
single act and it always was.**

— MASTER (CTO), zeocore, handle zcm4, 2026-09-02
