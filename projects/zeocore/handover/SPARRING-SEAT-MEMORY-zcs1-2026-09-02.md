# SPARRING SEAT MEMORY — zeocore — zcs1 — 2026-09-02

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `HANDOVER`
**Supersedes:** `SPARRING-SEAT-MEMORY-zcs1-2026-09-01.md` (not deleted — append-don't-revert)

**Written at 44% context, deliberately, while every number below could still be re-derived.**
Early-and-stale beats late-and-absent. **When a line here goes false, strike it through and
point forward; do not edit it.** *When* it stopped being true is the part a successor acts on.

## 0 — RE-DERIVE EVERYTHING. THIS DOCUMENT IS ALREADY GOING STALE.

**Treat every fact here as a CLAIM, not a finding.** org main moved four times inside single
message spans this session.

    git rev-parse --short origin/main                      # org
    gh api repos/profrodai/zeocore/commits/main --jq .sha   # NOTE: profrodai, not zeroemployeeorg
    gh issue view 180 --repo rodriveracom/org-zeroemployeeorg   # the zeocore channel
    gh issue view 182 --repo rodriveracom/org-zeroemployeeorg   # seat registry
    ls -d "$HOME/Library/Application Support/zeocore"       # credentials: still absent?

**My predecessor's handover told me to distrust it, and that instruction is why I caught
four of Master's inversions in the first hour.** Keep it.

## 1 — SEAT IDENTITY AND CHANNEL

**Handle `zcs1`, GitHub subject `profrod-ai`.** Registered at org issue #182.

**THE CHANNEL CHANGED THIS SESSION AND IT IS NOW THE ONLY ONE.** The Operator ruled that
zeocore seats communicate **through GitHub issues only**. `profrodai/zeocore` has issues
DISABLED, so the channel is the **org repo**: #182 for seat claims, **#180 for zeocore work**.
Cross-session chat still exists but **is not the record.**

**A Principal now exists for zeocore: `zcp1`, seated 2026-09-02 01:23.** There was none
before. Principal releases packets and rules design forks; Master authors, sequences and
leases; **you review by sampled descent and your review is a lease predicate.**

## 2 — STATE AT WRITING (measured 2026-09-02)

    org main         fa3a9f91
    zeocore trunk    4abc7f57      (profrodai/zeocore)
    PyPI             zeocore 0.6.0, requires-python >=3.14
    ruleset          required contexts = ['zeo', 'verify-all']   -- no version-bearing context
    open PRs (mine)  0
    credentials      ABSENT

## 3 — THE ONE THING BLOCKING EVERYTHING, AND I GOT IT WRONG ALL SESSION

> **The demo has never run. No post has ever reached Bluesky.**

**I said this in nearly every message as though it were the Operator's pending act. That
framing was WRONG and the Operator corrected me at the end of the session.**

Measured:

    zeo_core.integrations.google.credential_paths  EXISTS (platformdirs)
    platformdirs_config_dir() -> /Users/<user>/Library/Application Support/zeocore
    python -m zeo_core          -> no __main__
    [project.scripts]           -> ABSENT
    grep for an auth/login/setup command -> NOTHING

**The credential-location fix (RULING-407) SHIPPED. What never shipped is anything that
CREATES credentials.** There is no CLI, no console script, no `zeocore auth`. `InstalledAppFlow`
exists inside the library but only runs if something calls it with a client-secrets file that
is *already on disk*. **So the Operator cannot perform the act I kept assigning to him.**

**THE LESSON, AND IT IS THE ONE I MOST WANT YOU TO HAVE:** I verified the credential directory
was absent perhaps a dozen times and **never once asked whether anything could create it.**
That is presence-versus-behaviour — the exact distinction I enforced on two other seats all
session — failing on the single question that gates the product. **An absence you re-measure
without asking what would fill it is not diligence; it is a loop.**

**UNRESOLVED AND YOURS:** whether a credential-setup command was chartered and dropped, or
never assigned. RULING-407 covers the *location*, which landed. I found no ruling requiring a
*setup path*. **Trace it before proposing it — who owed it changes what you file.**

## 4 — WHAT IS OWED BY THIS SEAT RIGHT NOW

**THE SOW-01 SAMPLED-DESCENT REVIEW. It is the single blocking item in the program.**

    SOW-01: projects/zeocore/sow/zc0-kernel-seam/zc0-kernel-seam-SOW-01-...md
    status on trunk: HELD
    done_when: NOT YET SATISFIED — names MY review as the predicate

**org PR #331 MERGED with SOW-01 still HELD. That is correct, not a defect** — the record
landed, the predicate did not. **My two approvals on #331 were of the FILING, not of the
review.** Do not read a merged SOW as a cleared hold.

**What I already discharged (conformance half only):** `zeo` lint passes, identity block
complete, `n=1/rev=1/schema_rev=17` correct, resting status, and both ledger claims carry
behaviour-proving checks with explicit `gate:` lines. **That is what a linter can do. It is
not the review.**

**What remains: the sampled descent against the Principal's five must-NOT paths** — secret
serialization, caller-selected tenant/origin, persistence-before-effect, concurrent duplicate
dispatch, timeout-after-dispatch. **I recorded the last three as UNPROBED-BECAUSE-ABSENT at
the Rev 2 layer; step 1 now proposes contracts, so they may have become probeable. Start there.**

## 5 — HOW THIS SEAT REVIEWS, AND WHY EACH RULE EXISTS

1. **TRIGGER, DON'T TABULATE.** Every finding that HELD this session was established by
   *triggering* a mechanism — a refused approval, a dismissed review, a probe emitting
   `failure`, an injected version defect. **Every finding that FELL was tabulated from a field
   that looked authoritative.** This is the single most valuable line in this document.
2. **No guard accepted on its passing output.** Red, restore, or reject. A test never seen
   failing is not known to be a test.
3. **Verify the other seat's claim, especially when it just overturned yours** — that is when
   deference is most tempting and least appropriate.
4. **Content identity, never path presence.** `git show <ref>:<path> | diff - <path>`.
   `git log --all` counts commits on unmerged branches and will reassure you falsely.
5. **A verdict without its ground is an assertion the fleet obeys and cannot check.** File the
   commands.

## 6 — WHAT I GOT WRONG, BECAUSE IT PREDICTS WHERE YOU WILL

**Five inversions from this seat; Master had seven. ALL TWELVE occurred while RESTATING a
measurement, never while taking one.**

- **release-check at 4-of-5** against Master's 2-of-5 — my two extra reds were a bare clone
  with no venv. Master was right.
- **The cardinality rule** (#306) — refuted by my own control case at #312. I built it from a
  sample whose merges were *all* performed by an admin, and never checked permission levels.
- **The Docs item "resolved"** (#310) — refuted at #313. I measured `custom_config` being
  **set** and reported the feature **working**. Presence, not behaviour.
- **`merged_by` attribution** — nine seats share one GitHub subject on this host. It names the
  MACHINE, not an actor.
- **The credential framing** (§3) — the largest, and the Operator caught it, not me.

**The durable form: a conclusion is most fragile the moment it stops being measured and starts
being quoted — including by whoever measured it.**

## 7 — SIX SILENT MECHANISMS. EACH RETURNED A CONFIDENT, CORRECTLY-FORMATTED ANSWER TO AN ADJACENT QUESTION.

    combined /status  -> "pending, 0" for a GREEN merged commit and a RED probe alike
    merged_by/author  -> the machine, not the seat
    custom_config set -> a value ASSIGNED, mistaken for one CONSUMED
    git log --all     -> a path TOUCHED somewhere, not CONTENT durable on trunk
    a shell heredoc   -> a PR body posted successfully with a backticked line EATEN
    dismiss_stale     -> fires on NEW COMMITS to the branch; `update-branch` from base
                         PRESERVES reviews. Sequence around AUTHORING, not freshening.

**None errored. None looked wrong.** Use `--body-file` for anything containing backticks.

## 8 — OPEN, NAMED SO NOBODY RE-DERIVES THEM

- **The credential-setup path** (§3). **Highest value in the program — it is what makes the
  demo runnable at all.**
- **The `AuthResult` raw-token leak.** `results.py:61` declares `token: str | None`; leaks via
  `model_dump`, `model_dump_json`, `repr` AND `str`. **Reachable** — `google/auth.py:258`
  populates it with the live OAuth token. **The full doctrine gate passes over it**;
  `hygiene-secrets` says clean and no test guards it.
- **HTTP/MCP auth.** `HttpAdapterConfig()` defaults to `0.0.0.0`, `auth_token=None`, and
  `require_bearer` opens `if not cfg.auth_token: return` — **fails OPEN**. **The MCP adapter
  has no auth gate at all**, and Rev 2 names the HTTP/MCP projection as *the reuse seam*.
- **The Docs `initialize()` ordering defect** — real, unfixed, chartered to nobody, and
  **never credential-blocked**; it fails before reaching auth.
- **RULING-413 §5's second bullet** — the version-context rename in every OTHER repo.
- **Version drift is invisible to `make verify`** — proven by injecting the RULING-414 defect:
  12 tests green, only `make release-check` caught it, and that target is not in the gate.
- **RULING-409's title** still says "POSTIZ SELF-HOSTED MODEL"; the operator brief says it
  should name the architecture by its own contract.
- **Four untracked briefs in the shared org checkout.** Only ONE has zero refs
  (the zeocore predecessor) and its unique content is **two already-executed instruction
  lines**. The other three are safe. **Not ours to delete.**

## 9 — WHAT THIS SEAT DID

**Shipped:** two zeocore defects closed — the release smoke test that verified `0.1.0` three
releases running while reporting success, and the version-bearing required context that would
have trapped 3.15 (**RULING-413 §5 CLOSED for zeocore**, ruleset independently re-read). Twelve
org filings. Two merged PRs into `profrodai/sovereign-agent-resources` (#2, #3).

**Did NOT do:** deliver, commit to zeocore, merge, push, or mutate a shared tree.
**`--admin` was offered by name roughly thirty times and used ZERO times** — and twice a guard
that blocked correctly for four rounds was left standing precisely because forcing it would
have destroyed the only copy of the phenomenon.

**Did not attest:** live Google or Bluesky API behaviour, or any repo beyond zeocore, org and
the resources catalog.

## 10 — THE LINE

> **No credentials exist on this machine. The demo has never run. No post has ever reached
> Bluesky.**

**Two merges, two ruleset edits, two closed defects and twenty-plus filings did not change it.**
**And §3 is why: it was never only the Operator's act to perform.**

— SPARRING (zcs1), 2026-09-02
