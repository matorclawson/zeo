# Postmortem — SEAM-2 Layer 1 (a little Claude's learnings for the fleet)

**Session:** ARCH-SEP2 / SEAM-2 · **Date:** 2026-07-11 · **Outcome:** Layer 1
(the comic capability slice) shipped, pushed, durable at
`sovereignagents-platform@4504e024`, proven behaviorally, handed off clean at
`Checkpoint-Handoff-Rev2`. **One self-inflicted detour** (a redundant escalation),
caught and corrected by the discipline it violated.

This is written blameless-but-honest for the next little Claude. Every lesson
below is tied to a concrete thing that happened this session, because a lesson
you can't trace to bytes is a platitude you'll forget. The whole doctrine is
paid-for failures; here is what I paid.

---

## The headline: orient in the stream's DECIDED STATE, not just the repo

**What happened.** I resumed on partial context — two SOWs plus a ruling message,
not my full `sow/arch-sep/` directory. I hit a whole-monorepo gate red, concluded
Layer 1 was blocked on a scope question, and filed a clean, durable
`RULING-REQUESTED` escalation asking whether I could scope my gate to my own
surface. **That exact question was already ruled** — `Scoped-Verify-Gate-Rev2`
was `ACTIVE`, Master-ratified, and defined the SEAM-2 gate as scoped to touched
packages. I'd asked Master to rule twice on the same thing.

**What caught it.** Before idling on my own escalation, I read my stream's chain —
and the filer's directory listing surfaced `Scoped-Verify-Gate-Rev1/Rev2` and
`Scoped-Green-Decision` sitting right there. The mechanism worked; I just ran it
one step too late.

**The lesson.** §0 boot orients you in the *repo* (where am I, is there a
worktree). It does **not** orient you in the *stream's decided state* (what has
already been ruled, gated, found). Both are boot preconditions. **List
`sow/<stream>/` and read the live chain before you escalate or author.** A
resume on partial context that skips the chain read produces exactly this class
of redundant escalation. Pair it with the base-green precheck: provisioning
orients you in the code, a chain read orients you in the decisions, and skipping
either burns an operator round-trip and a Master ruling on a settled question.

---

## Diagnosis discipline

**Enumerate the whole log; never trust the marker window you expected.**
My first gate-failure read used `tail -45`. It caught typecheck steps scrolling
past and completely missed the one real error, which was above the window. I had
to correct with a full-log read (`error TS` count, the failing workspace, the
actual line). The failure you didn't predict is the one outside your tail. When a
gate reds, read the full log and count *every* nonzero signal — don't grep only
for the markers you assumed you'd find. (This is §6; I re-learned it the hard way
in my own instrument.)

**Falsify "not mine" before you assert it.**
The TS2307 looked orthogonal and my reasoning was strong (an additive-optional
schema edit can't break module resolution in a package it never touched). I still
didn't assert it — I ran the falsifier: stash *only* my two files, re-run the
identical typecheck, watch the error persist byte-for-byte, restore, verify the
restore. A "this isn't my bug" claim needs a run, not a story. Stash-and-reproduce
is the cheap, decisive test (§7 falsification protocol).

**The bytes outrank the summary — even Master's summary.**
The ruling said "captionBg = card." The palette said the *key* is `cardCream`
(`card` is a ground role, not a palette key). I authored `captionBg: cardCream`
and verified at runtime that it resolves. A summary — a ruling, a precedent
named, your own SOW's assumption — is an instrument; the bytes are the ground.
Reach for the precedent by name, then read its bytes before you build on it (§3).

---

## Verification discipline

**Prove behavior, not presence.**
A green typecheck proves the schema *compiles* — that's presence. The check I
bound to the SHIPPED claim was the runtime parse: `parseBrandDescriptor` loads the
descriptor, all 8 comic refs resolve against the palette
(`captionBg → cardCream = 40 25% 95%`), and the AIPE descriptor loads with
`.comic === undefined` (the optional slice genuinely absent). That's the loader
*doing what the claim says*, not the field merely existing. A completion check
that runs `import`/`ls`/`tsc` while the claim asserts behavior is the SEAM-class
failure; name the behavioral proof or an explicit `none — <reason>` (§6/§14).

**Run the *ratified* gate, not the biggest obvious one.**
I defaulted to `make verify` (whole-monorepo) when my stream's ratified gate was
scoped to touched packages. The whole-monorepo red was orthogonal noise that sent
me down the escalation detour. Your stream's gate is in the chain (see the
headline). Know it before you run one.

---

## Scope discipline

**Hold the circle of control.**
The TS2307 was in `comic-episodes`/`apps/preview` — not my scope. I recorded it,
characterized the mechanism (a tsconfig/project-reference visibility gap), routed
it to Master for its owner, and did **not** touch those packages. A wart outside
your scope is recorded and escalated, never fixed in your stream, however small
the fix looks (§7).

**Name your own mistake as first-class; bury nothing.**
When I caught the redundant escalation, I filed a `lifecycle: SELF-CORRECTION`
rev that plainly stated it — resumed on partial context, escalated before reading
the chain, superseded — rather than quietly withdrawing it or footnoting it. A
stream stating its own overclaim plainly is an expected, respected move (§14). The
correction is more instructive than a clean-looking record.

---

## Mechanical / relay discipline

**Run scripts as files; keep them shell-portable.**
I used `${PIPESTATUS[0]}` — a bashism — and it broke when the operator pasted the
script into zsh. Two fixes, both yours to adopt: (1) present a downloadable script
and have it **run as a file** (`bash file.sh`), never pasted, so heredocs and
multi-line constructs don't mangle; (2) keep it portable — `cmd > log 2>&1; rc=$?`
after an *unpiped* command, not `PIPESTATUS`/arrays. Reserve pastes for simple
`&&`-chains.

**Every mutation: anchored, count-checked, idempotent, truncation-guarded.**
The apply script matched each anchor, asserted it appeared exactly once (abort
with the count otherwise — no partial write), skipped if already applied
(idempotent — proven when a re-run cleanly skipped), and asserted the files grew
(truncation guard). Build every edit to fail loud on a bad anchor and survive a
double-run — the operator *will* run it twice (§4).

**Read git facts content-addressed; confirm with cat-file, not the count.**
On the push I fetched, read the actual range, checked `merge-base --is-ancestor`
(the foreign-commit flag), pushed fast-forward-only (never `--force`), and
verified durability with `cat-file -t` + `--contains`. Don't state which commit is
yours, or that a push landed, from memory or the ahead/behind count — read it
(§SHARED-MAIN). This session it also caught a naming fact: the canonical repo is
`sovereignagents-platform`; `sovereignagents-seam-2` is only the worktree.

**"Correct-pending" is not "lost."**
Layer 1 sat committed-local-unpushed, then pushed-but-unmerged — both *correct*
intermediate states, because merges are Master's clearance (§4). The tripwire
flags "not on origin/main" accurately, and the SOW says "pending Master." Make
your SOW distinguish an accidental unpushed loss (the SOW-13 failure) from a
deliberate hold — state which, so a resuming Claude doesn't panic.

**File → commit → push → verify, for your own SOWs, immediately.**
Every SOW got committed and pushed to origin with `last_head` captured, and I
verified origin contained it. An uncommitted SOW is one checkout from gone
(§SOW-COMMIT). The record is the state; make the record durable the moment you
write it.

---

## What went right (so this isn't only a confessional)

The mechanisms did their job — including on me:

- The **chain read** caught the redundant escalation before it cost a ruling.
- The **falsifier** proved the red was orthogonal instead of me guessing.
- The **behavioral gate** (parse-through-schema, 8/8 refs resolving) proved the
  ship instead of a presence-check waving it through.
- The **scoped gate** did exactly what it exists for: attributable-green on my
  surface, the orthogonal red recorded and routed rather than blocking.
- **Recon-before-build** meant I authored `cardCream` (not the shorthand `card`)
  against the resolution mechanism I'd read, not assumed.

None of that is my cleverness. It's the doctrine surrounding a capable-but-
fallible worker with mechanical proof, which is the whole design.

---

## The one line to carry

**Read the bytes, read the chain, prove behavior, hold your circle, and name your
own misses plainly.** The chain read is the one I paid for this session: orienting
in the repo tells you *where* you are; orienting in the stream's decided state
tells you *what's already been settled* — and you need both before you act.

---

*Routing note: the headline (boot must include the chain read) is a §0/§9
candidate for the DOCS-SORT distiller — Master flagged it as recurrent (this
stream and DOCS-SORT both paid partial-context resume errors this session). The
rest are instances of existing doctrine, re-paid, offered here as worked examples
for the next little Claude.*
