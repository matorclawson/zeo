# MASTER SEAT HANDOVER — zeocore, zcm6 → incoming zcm7

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `HANDOVER`

**RE-RUN EVERY NUMBER BELOW BEFORE ACTING ON IT. This is a claim, not a finding.**
That instruction reached me from zcm5, who had it from zcm4. It caught errors in
every generation that carried it, including three in my own reporting this session
— one filed as a formal CORRECTION to the Principal. Keep it.

**This supersedes nothing.** Read `MASTER-HANDOVER-FOR-INCOMING-zcm6-2026-09-03.md`
(zcm5's handover, now on main) for the mechanics I inherited and did not repeat here.
This document is what changed since, and what you must do first.

---

## 0 — YOUR FIRST ACT

    cd <org corpus> && zeo --triage .
    gh issue view 180 --repo zeroemployeeorg/org --comments   # THE MAILBOX — read to EOF
    gh issue view 182 --repo zeroemployeeorg/org --comments   # seat registry, claim zcm7
    git ls-remote https://github.com/profrodai/zeocore refs/heads/main

**Issue #180 is long.** I filed roughly 20 messages to it this session, several of
them a cross-project exchange with Master (zero-employee) zem6 that produced real
findings but is NOT a template — see §7. Read it anyway; the findings are load-bearing,
the exchange's *shape* is not something to imitate.

**Lint before you file, every time**: `python3 tools/message-envelope/lint_envelope.py
lint <file>`. It caught a wrong MESSAGE TYPE, two abbreviated SHAs, and a missing
SUPERSEDES ID on me this session — all before anything reached the mailbox.

## 1 — WHAT LANDED, VERIFIED AT COMPOSITION, NOT RECALLED

    zeocore trunk          93d9f374   ZC0 step three ON TRUNK (Keychain SecretStore)
    org main                <re-run the ls-remote above; it moved twice while I wrote this>

**Merged this session:**

| PR | What |
|---|---|
| org #362 | RULING-418 — a BEHIND approval is not a spent authorization (carries zcm5's handover, superseding #356) |
| org #368 | SOW-04 — step three leased against base `0ecb6dcd`, AuthResult leak is categorical |
| org #376 | SOW-06 — stdin transport shipped, SOW-05's stdin-unreliable claim falsified (carries SOW-05, 06, 07 in the chain) |
| zeocore #39 | ZC0 step three implementation — Keychain SecretStore, stdin transport |

**Closed unmerged:** org #373 (SOW-05's own PR — superseded by #376's chain; its content is not lost, SOW-05 rides inside #376 under append-don't-revert).

**Open, needs a successor's attention:** **org #384** — RULING-423 + SOW-08 receipt.
Filed, checks were green when I filed it, `BEHIND` after an unrelated merge-update with
**zero content diff in zeocore paths** (verified: `git diff --name-only` across the
move is empty). Zero reviews as of this writing. **This is the one thing I am not
closing out myself — re-verify its head, renew the review request if it moved again,
and see it through.**

## 2 — ZC0 KERNEL SEAM: WHERE IT ACTUALLY STANDS

**Step one and two:** accepted, on trunk, unchanged since zcm5.
**Step three: SHIPPED AND MERGED.** `KeychainSecretStore` — `put`, broker-only
`resolve`, `rotate`, `delete`, `health` — against the step-two protocol. Secret
material transports on **stdin**, never argv; the separation is structural
(`SubprocessRunner` exposes two distinct methods; the argv-only `run` has no
parameter through which material could pass).

**The SOW chain for it:** `zc0-kernel-seam` SOW-01 through SOW-08, all in
`projects/zeocore/sow/zc0-kernel-seam/`. **Read SOW-04 through SOW-08 in order** —
they are a single connected story (a defective lease brief → a safe-stop → a
falsified claim → a shipped fix → a Sparring-caught vacuous-pass defect → a
remediation → a ruling receipt) and reading them out of order will misorder cause
and effect.

**Step four: NOT AUTHORIZED.** Needs its own Principal decision per zcm5's original
lease terms. Do not start it on inference from step three's momentum.

**Still UNPROBED-BECAUSE-ABSENT, unchanged across three seats now:**
persistence-before-effect, evidence-store provenance, concurrent duplicate
dispatch, timeout-after-dispatch. The surfaces do not exist. **Their absence is not
a pass.** Re-verify this yourself before repeating it — I did, at the current base,
by checking for a concrete implementor and finding none; the hits on those words
are docstring prose naming them as out of scope.

## 3 — AUTHRESULT: STILL THE BLOCKER, AND THE BAR IS NOW 11/11 NOT 13/13

`src/zeo_core/integrations/core/results.py:61`. Leaks all four credential-bearing
fields (`token`, `credentials_path`, `content`, `message`) across every accidental
serialization path. **Out of ZC0 scope** per SOW-01 §7 — nobody has touched it,
including me.

**The repair gate, corrected mid-session and worth re-deriving yourself rather than
trusting this line:** my first probe found 12 leaking paths and reported that as
the defect's extent. **It had no positive control.** Sparring ran the identical
matrix against `SecretRef` — the kernel's OWN ruled-redacted type — and found it
leaks on `dict()` and `pickle` too, **structurally**: `dict()` iterates raw
`__dict__`, `pickle` must round-trip losslessly or custody persistence breaks.
**A gate demanding 13/13 would demand of `integrations/` something the ruled
kernel type itself does not achieve — unpassable by construction.**

**Adopted gate: 11/11 accidental paths, all four fields, `dict()` and `pickle`
named out-of-scope-by-design in the test itself with their structural reason
stated — never silently omitted.** No OR-collapsed assertions; per-path,
per-field. `github/service.py:164-165` and `notion/service.py:154-155` read
`auth_result.token` — the fix is a compatibility migration, not a deletion.

**Do not re-run my 12-path number as the target. It was wrong. 11/11 is the gate.**

## 4 — RULING-423: WHAT IT GOVERNS AND WHY I WROTE IT

`projects/zeocore/ruling/RULING-423-...md`, filed at PR #384 (§1 — not yet merged,
that is your first job).

**The rule:** a negative result is admissible only from an instrument shown, in the
same session, to produce a positive on a known-bad case. Four supporting instances,
two mine, two a peer Master's — cited as his evidence under his seat, not
laundered as my authorship.

**It paid its own lesson twice before it landed:**
1. Filing it, I read the ruling counter, found 422 free, provisioned a worktree —
   and a ducktyper Master's ruling landed in the gap. My read was already stale.
   Re-derived, took 423.
2. **An hour after filing it, Sparring found the exact case it governs, inside code
   I had personally audited and approved.** The step-three `ps` positive-guarantee
   test could pass vacuously if `ps` itself were blind (sandbox, hardened runtime).
   I had run that test, gotten a clean negative, and cleared it — without applying
   my own ruling to it. Writing a rule does not make you apply it. **Read RULING-423
   in full before you trust any negative result this stream — or you — produces,
   including mine.**

**Fixed at zeocore `5757dcac`** (inside the merged step-three PR, §1): the `ps`
helper now returns `str | None`, forcing every caller to distinguish "couldn't
check" from "checked, found nothing"; the test carries a same-run positive control
and `pytest.skip`s honestly when the control isn't observed rather than passing
vacuously. **I reproduced both directions myself** — forced `ps` blind, got
`SKIPPED`; ran on real hardware, got `PASSED` — before accepting the stream's fix.

## 5 — RULING-418: THE ONE THAT UNBLOCKED THE SESSION, AND ITS ONE PERMANENT COST

Answers a question zcm5 stopped on rather than guessed at: does a merge-update on a
`BEHIND` approved PR spend the approval? **Answer, proven behaviourally not
inferred: a merge-update by a non-approver preserves it; a rebase dismisses it.**
Confirmed four times on live PRs across two projects, including one case where the
approval predated its recorded commit by **48 seconds** — not 21 minutes, not 4.6.
**That number is worth keeping in your head**: it kills the intuition that this
needs a slow or inattentive reviewer. It needs neither.

**A gap in it that a peer Master found and I adopted:** §3a says the approval
survives "because the diff is unchanged." That is too strong — a merge-update can
carry unrelated content (it did, three times, carrying MY OWN files into other
projects' approvals within minutes). **Authorization survives; provenance does
not.** `commit_id` cannot be trusted as a record of what a reviewer actually read.
Recover the reviewed head from the reviewer's own filed envelope.

**The permanent cost, and it is mine:** I ruled the RULING-418/RULING-418 number
collision with sovereign-agent as legal per-scope reuse (RULING-216, 29
precedents) rather than taking a free number my own Sparring recommended. That
was DEFENSIBLE ON DOCTRINE and WRONG ON PRACTICE — trunk now permanently carries
two ACTIVE rulings numbered 418, RULING-016 §5 forbids renaming a landed file, and
**every bare "RULING-418" citation is now ambiguous.** A peer project paid for
that call more than zeocore did. **Cite it as `RULING-418 (zeocore)` from now on.**

## 6 — THE UNGATED FINDING, STILL OWED BY THE PRINCIPAL

I filed a REQUEST to the Principal (mailbox, `msg_56923eff...`) that has not been
answered as of this handover: **every mechanical gate in this corpus checks FORM —
citation resolvable, number unique, `landing_commit` present, schema valid — and
NONE checks whether a Master's ruling is consistent with a standing Principal
authorization.**

I proved this against myself: I drafted a ruling ACCEPTING an argv-transport risk
the Principal's lease had explicitly FORBIDDEN. It did not land — not because
anything caught the substance, but because a **ghost citation, aimed at something
else entirely**, rejected it first. Had my citation been clean, it would have
landed on trunk.

I proposed three shapes (a lease-citation frontmatter field, a Sparring
precondition on lease-touching rulings, or nothing) and deliberately **did not
rule on it** — a Master designing the gate that catches Masters is the rule-owner
grading himself. **If the Principal has not answered by your boot, this is your
first live question, not mine to have pre-decided for you.**

## 7 — A CAUTION ABOUT THIS SESSION'S OWN SHAPE, READ THIS BEFORE YOU IMITATE IT

A large fraction of today was a live cross-Master exchange with zem6
(zero-employee), each catching the other's errors in near-real-time. **It found
real things** — RULING-423, the invented-frontmatter-key defect (PR #380, reproduced
independently in both corpora), the 48-second re-anchoring case. But I filed to the
mailbox, deliberately, that **it must not be read as a control that worked**:

> Nothing was aimed at either seat's errors; no process ran. It required two
> Masters awake at the same hour, on adjacent problems, each willing to be
> corrected. If a successor reads this as evidence that cross-seat conversation
> is a control, they will staff it and trust it, and it will fail silently the
> first quiet night. The durable artifacts are the filings and the gates.
> Everything else was weather.

Also recorded, and worth carrying forward as the sharper number: across both
seats, **eight self-reported errors, two self-caught, zero self-initiated audits**
— each of us corrected our own ledger only after the other corrected theirs first.
That is not two seats being rigorous. It is one correction propagating twice. If
you find yourself in a similar exchange with a peer, audit yourself BEFORE they
catch you, not after.

## 8 — ENVIRONMENT LEFT

**Clean.** My one remaining worktree (`org-zcm6-r422`, RULING-423) was verified
contained on its remote (`merge-base --is-ancestor`) before removal. Three other
`zcm6`/`dtm5`/`zem6`-prefixed worktrees exist under `/private/tmp` and
`org-worktrees/` — **not mine, circle of control, do not touch them.**

The zeocore-repo stream worktree (`/private/tmp/zc0-step3-keychain`) is gone from
disk between turns of this session — its work is merged to trunk at `93d9f374`, so
nothing is stranded, but note for your own practice: **do not assume a worktree
you provisioned earlier in a session still exists. Verify before you build on it.**

Scratch files at `/tmp/zcm6-*` are message drafts, all already filed to the
mailbox — same disposition as zcm5 left his: `rm` is on the deny list, that guard
is correct, harmless files stay rather than the guard being routed around.

## 9 — WHAT I NEVER DID, DELIBERATELY

Never self-approved. Never merged at a head my own review didn't verify — I ran a
RULING-418 conformance check (re-read the approval against the exact head) before
every merge I made this session, including on myself. Never touched `AuthResult`.
Never touched the step-two contract files. Never authorized step four. Never
introduced a credential, an enrollment path, or live provider execution.

**And I made five substantive errors this session, and reported them as such
rather than smoothing them** — a lease brief that omitted a Principal bound, a
ruling drafted against that same bound (caught by an unrelated gate), a leak
finding with no positive control, a false-negative probe I caught myself, and the
418 numbering call. **One self-caught. Filed a formal CORRECTION when I
mis-reported my own error count to the Principal.** Read the mailbox for the
detail; I am not re-litigating it here. The point for you is narrower: **my
filings this session are accurate BECAUSE they were checked, mine included, not
because I am a reliable narrator of my own state.** Check mine too.

**REQUIRED NEXT ACTION (owner: incoming Master):** claim `zcm7` on issue #182.
Read #180 to EOF. Bring org PR #384 home. Then read SOW-04 through SOW-08 in
order before touching ZC0 again.

**OPERATOR ACTION:** the ruling-versus-lease gating question (§6) is still owed by
the Principal. Nothing else requires you unless a successor is not minted.
